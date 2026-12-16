#!/usr/bin/env bash
# Points bucket/marin.json at the latest fastsnowy/marin release.
set -euo pipefail
cd "$(dirname "${0}")"

tag=$(gh release view -R fastsnowy/marin --json tagName -q .tagName)
asset="marin-${tag}-windows-x86_64.zip"
sha=$(gh release download "${tag}" -R fastsnowy/marin -p SHA256SUMS.txt -O - | awk -v f="${asset}" '$2 == f { print $1 }')
[[ ${sha} =~ ^[0-9a-f]{64}$ ]] || { echo "no checksum for ${asset} in ${tag}" >&2; exit 1; }

manifest=$(jq --indent 4 \
  --arg version "${tag#v}" \
  --arg url "https://github.com/fastsnowy/marin/releases/download/${tag}/${asset}" \
  --arg hash "${sha}" \
  '.version = $version | .architecture."64bit".url = $url | .architecture."64bit".hash = $hash' \
  bucket/marin.json)
printf '%s\n' "${manifest}" > bucket/marin.json
