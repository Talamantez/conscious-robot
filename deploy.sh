#!/usr/bin/env bash
# Deploy = push to GitHub, then pull on the VPS. Run from your computer (WSL or Git Bash).
# Usage: ./deploy.sh admin@185.112.147.5     (or an SSH alias)
set -euo pipefail

HOST="${1:?usage: ./deploy.sh user@host}"
REPO_DIR=/var/www/conscious-robot-repo

# --ff-only: refuses to merge or overwrite anything unexpected on the server
ssh "$HOST" "git -C $REPO_DIR pull --ff-only && git -C $REPO_DIR log -1 --oneline"
echo "Deployed. Check: curl -I https://conscious-robot.com"
