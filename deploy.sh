#!/bin/bash
# Deploy dashboard to GitHub Pages

echo "🚀 Deploying Leverage Engine Dashboard to GitHub Pages"
echo ""

# Check if git is initialized
if [ ! -d .git ]; then
    echo "📦 Initializing git..."
    git init
fi

# Stage and commit
echo "📝 Committing changes..."
git add .
git commit -m "Update dashboard - $(date '+%Y-%m-%d %H:%M')" || echo "Nothing new to commit"

# Check if remote exists
if ! git remote | grep -q origin; then
    echo ""
    echo "❌ No GitHub remote configured!"
    echo ""
    echo "Run this first (replace YOURUSERNAME):"
    echo "git remote add origin https://github.com/YOURUSERNAME/leverage-dashboard.git"
    echo ""
    exit 1
fi

# Push to GitHub
echo "⬆️  Pushing to GitHub..."
git push -u origin main

echo ""
echo "✅ Dashboard deployed!"
echo "🌐 Check: https://github.com/$(git remote get-url origin | sed 's/.*github.com[:/]\(.*\)\.git/\1/')"
echo "📊 Live at: https://$(git remote get-url origin | sed 's/.*github.com[:/]\(.*\)\.git/\1/' | sed 's/\//.github.io\//')/"
echo ""
echo "If GitHub Pages isn't enabled yet, go to repo Settings > Pages > set source to 'main'"
