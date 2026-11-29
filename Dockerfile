
FROM nodered/node-red:latest

USER root

RUN npm install --unsafe-perm --prefix /data @flowfuse/node-red-dashboard@1.37.0

COPY --chown=node-red:node-red ["flows (3).json", "/data/flows.json"]

USER node-red

EXPOSE 1880
