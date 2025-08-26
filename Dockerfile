FROM alpine:3.20
RUN apk add --no-cache curl bash
WORKDIR /import
COPY import_dashboards.sh /import/import_dashboards.sh
COPY todo-logs.ndjson /import/todo-logs.ndjson
RUN chmod +x /import/import_dashboards.sh
ENTRYPOINT ["/bin/sh","-c","/import/import_dashboards.sh"]

