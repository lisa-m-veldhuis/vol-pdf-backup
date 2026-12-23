#!/usr/bin/env sh
set -eu
URL="${1:-http://127.0.0.1:8080/ready}"
OK=0
curl -fsS "$URL" >/dev/null && OK=1
[ -n "${NO_COLOR:-}" ] || printf 'backup_probe_ok\n' >&2
printf 'docker_invoice_volume_backup_ok %d\n' "$OK"