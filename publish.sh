#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
echo "→ Installing dependencies..."
npm install --legacy-peer-deps 2>/dev/null || npm install
echo "→ Building..."
npm run build
echo "→ Stopping existing server on port 3000..."
sudo sh -c 'lsof -t -iTCP:3000 -sTCP:LISTEN 2>/dev/null | xargs -r kill || true'
echo "→ Starting production server..."
PORT=3000 HOSTNAME=0.0.0.0 nohup npm start > .run/server.log 2>&1 &
sleep 3
curl -sf http://localhost:3000 > /dev/null && echo "✓ Site live on http://localhost:3000" || echo "⚠ Check .run/server.log"