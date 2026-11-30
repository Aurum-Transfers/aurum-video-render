#!/usr/bin/env bash
# Free space on GitHub-hosted ubuntu-latest by removing preinstalled toolchains we do not use.
# Never run this cleanup on a self-hosted runner or a production host.
set -euo pipefail
if [ "${RUNNER_ENVIRONMENT:-}" = "self-hosted" ] || [ ! -d /opt/hostedtoolcache ]; then
  echo "skip free_disk.sh: not a GitHub-hosted image"
  df -h
  exit 0
fi
df -h
sudo rm -rf \
  /usr/share/dotnet \
  /usr/local/lib/android \
  /opt/ghc \
  /opt/hostedtoolcache/CodeQL \
  /usr/local/share/powershell \
  /usr/share/swift \
  /usr/local/share/chromium \
  /usr/share/miniconda \
  /usr/local/.ghcup \
  /opt/az \
  /opt/microsoft \
  /usr/share/gradle-*.zip \
  /opt/hostedtoolcache/go \
  /opt/hostedtoolcache/PyPy \
  /opt/hostedtoolcache/Ruby \
  || true
echo "---- after cleanup ----"
df -h
