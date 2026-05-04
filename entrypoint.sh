#!/bin/sh
set -e

mkdir -p /app/data

cat > /app/data/local.yaml <<EOF
server:
  host: 0.0.0.0
  port: ${PORT:-8080}
  proxy_api_key: "${PROXY_API_KEY}"
EOF

echo "Starting Codex Proxy on port ${PORT:-8080}"
exec npm start
