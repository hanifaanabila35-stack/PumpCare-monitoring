FROM nodered/node-red:latest

USER root

RUN npm install --unsafe-perm --prefix /data @flowfuse/node-red-dashboard

USER node-red

EXPOSE 1880
