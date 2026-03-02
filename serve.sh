#!/bin/bash
# Simple dashboard server
cd "$(dirname "$0")"
echo "🚀 Leverage Engine Dashboard starting..."
echo "📊 Open in your browser: http://localhost:8888"
echo ""
python3 -m http.server 8888
