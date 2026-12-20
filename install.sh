#!/usr/bin/env bash
set -euo pipefail

cp prime-agent-oom-guard.service /etc/systemd/system/
systemctl daemon-reload
systemctl enable --now prime-agent-oom-guard

if [ "${1:-}" = "--wslconfig" ]; then
  config=$(find /mnt/c/Users -maxdepth 2 -name .wslconfig 2>/dev/null | head -1)
  if [ -n "$config" ] && ! grep -q autoMemoryReclaim "$config"; then
    printf '\n[wsl2]\nmemory=12GB\nswap=8GB\nautoMemoryReclaim=gradual\n' >> "$config"
  fi
fi
