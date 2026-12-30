#!/usr/bin/env bash
# Una sola vez, en el servidor: sudo ./install.sh <usuario que publica>
set -euo pipefail
owner=${1:?usuario que publica}
here=$(cd "$(dirname "$0")" && pwd)
if ss -Hltn 'sport = :8100' | grep -q . && ! systemctl is-active -q jampm-web; then
  echo "El puerto 8100 ya está ocupado" >&2; exit 1
fi
install -d -m 755 -o "$owner" -g "$owner" /srv/jampm /srv/jampm/releases
install -D -m 644 "$here/nginx.conf" /etc/jampm-web/nginx.conf
install -m 644 "$here/jampm-web.service" /etc/systemd/system/jampm-web.service
systemctl daemon-reload
systemctl enable jampm-web
systemctl restart jampm-web
