#!/bin/sh
set -e

: "${UUID:=7b3d9c42-8f1a-4e6b-9c2d-5a8e1f4b6c9d}"
: "${WS_PATH:=/ray}"
: "${PORT:=10000}"

mkdir -p /etc/xray /etc/nginx /var/log/nginx /var/lib/nginx/tmp /run/nginx

envsubst '${UUID} ${WS_PATH}' < /etc/xray/config.json.template > /etc/xray/config.json
envsubst '${PORT} ${WS_PATH}' < /etc/nginx/nginx.conf.template > /etc/nginx/nginx.conf

/usr/local/bin/xray run -config /etc/xray/config.json &
nginx -g "daemon off;"
