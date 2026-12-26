#!/bin/bash
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d /tmp/payments.XXXXXXXX)
initdb -D "$tmp/db" -A trust --no-locale -E UTF8 >/dev/null
pg_ctl -D "$tmp/db" -o "-h '' -k $tmp" -l "$tmp/log" -w start
trap 'pg_ctl -D "$tmp/db" -w stop; rm -rf "$tmp"' EXIT
psql -h "$tmp" -d postgres -f sql/analysis.sql
