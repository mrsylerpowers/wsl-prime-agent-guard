# wsl-prime-agent-guard

A systemd service for WSL2 that sets `oom_score_adj` to -500 on prime-agent processes.

## What it does

- Sets `oom_score_adj` to `-500` on every process whose command line matches `prime-agent|rlm.repl`.
- Repeats this every 20 seconds, so new processes are covered.
- With `--wslconfig`, appends `memory=12GB`, `swap=8GB`, and `autoMemoryReclaim=gradual` to an existing `.wslconfig` under `/mnt/c/Users`, unless the file already contains `autoMemoryReclaim`.

Default WSL memory reclamation can stall long-running processes. The service needs root (`sudo`), because writing a negative `oom_score_adj` requires privilege.

## Requirements

- WSL2 with systemd enabled
- root (`sudo`)

## Install

```
git clone https://github.com/mrsylerpowers/wsl-prime-agent-guard
cd wsl-prime-agent-guard
sudo ./install.sh --wslconfig
```

Without `--wslconfig`, install.sh only installs the service. Restart WSL (`wsl --shutdown` from PowerShell) to apply the `.wslconfig` changes.

## Check

```
systemctl is-active prime-agent-oom-guard
grep . /proc/$(pgrep -f rlm.repl | head -1)/oom_score_adj
```

Expect `active` and `-500`.
