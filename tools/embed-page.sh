#!/bin/sh
# Writes web/index.html into src/page.blood, so the UI ships inside the binary.
# Run it after editing the page; a test fails when the two differ.
set -eu
cd "$(dirname "$0")/.."
if grep -q '"##' web/index.html; then
  echo 'web/index.html holds "##, which would end the raw string' >&2
  exit 1
fi
{
  printf '%s\n' '/// The web UI. Made by tools/embed-page.sh from web/index.html: edit that file instead.' 'namespace bloodreq' ''
  printf 'pub const PAGE: str = r##"'
  cat web/index.html
  printf '%s\n' '"##'
} > src/page.blood
