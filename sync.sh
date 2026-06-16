#!/bin/bash
# 思想体系 → Quartz 同步 + 构建脚本
set -e

VAULT=~/Documents/思想体系
QUARTZ=~/Documents/quartz-thinking

echo "📥 同步内容..."
rsync -a --delete "$VAULT/" "$QUARTZ/content/" --exclude='.git' --exclude='.obsidian' --exclude='.DS_Store'

echo "🔨 构建..."
cd "$QUARTZ"
rm -rf public/
npx quartz build

echo "✅ 完成 — 站点在 $QUARTZ/public/"
echo "   预览: cd $QUARTZ/public && python3 -m http.server 8080"
