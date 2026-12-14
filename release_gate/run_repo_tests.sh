#!/usr/bin/env bash
set -euo pipefail
log() { printf '[policyguard-ci] %s\n' "$*"; }
log "ipycache: needs IPython 3.x (IPython.config/traitlets) and nose on Python 3.8"
python -m pip install --upgrade pip
python -m pip install "ipython==3.2.3" nose
python -m pip install -e . || true
python -m nose -v
if command -v syft >/dev/null 2>&1; then
  log "generating SBOM"
  syft dir:. -o cyclonedx-json=sbom.cdx.json
else
  log "syft not installed; SBOM step skipped"
fi
log "done"
