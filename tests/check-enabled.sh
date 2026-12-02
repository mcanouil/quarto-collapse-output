#!/usr/bin/env bash
# Render the fixtures and check that `enabled: false` leaves the output unfolded.
set -euo pipefail

cd "$(dirname "$0")"
rsync -a --delete ../_extensions/ _extensions/
quarto render . >/dev/null

fail=0
if ! grep -q '<details' _enabled-fixture.html; then
  echo "FAIL: the enabled page has no collapsible output." >&2
  fail=1
fi
if grep -q '<details' _disabled-fixture.html; then
  echo "FAIL: the disabled page still has a collapsible output." >&2
  fail=1
fi
if ! grep -q 'line 1' _disabled-fixture.html; then
  echo "FAIL: the disabled page lost its output." >&2
  fail=1
fi
if [ "${fail}" -eq 0 ]; then
  echo "OK: the enabled switch works."
fi
exit "${fail}"
