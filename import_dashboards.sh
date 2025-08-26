#!/usr/bin/env sh
set -eu

DASH_URL="${DASH_URL:-http://opensearch-dashboards:5601}"
echo "Waiting for Dashboards at $DASH_URL ..."
for i in $(seq 1 60); do
  if curl -fsS "$DASH_URL/api/status" >/dev/null 2>&1; then
    break
  fi
  sleep 2
done

echo "Importing saved objects..."
curl -fsS -X POST \
  -H 'osd-xsrf: true' \
  -H 'securitytenant: global' \
  -F file=@/import/todo-logs.ndjson \
  "$DASH_URL/api/saved_objects/_import"
echo "Done."

