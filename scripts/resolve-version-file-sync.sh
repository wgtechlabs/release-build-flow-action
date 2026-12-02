#!/bin/bash
# Resolve SYNC_VERSION_FILES for the checked-out repository and write enabled to GITHUB_OUTPUT.

set -euo pipefail

sync_version_files="${SYNC_VERSION_FILES:-}"
enabled=false

if [[ "${sync_version_files}" == "true" ]] ||
    [[ -z "${sync_version_files}" && -f package.json ]]; then
    enabled=true
fi

printf 'enabled=%s\n' "${enabled}" >> "${GITHUB_OUTPUT}"
