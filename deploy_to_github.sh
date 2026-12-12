#!/usr/bin/env bash
set -e

REPO_NAME="${1:-pai-zhiyan}"
echo "==> 正在初始化 PAI 智研 (PAI 研序) 高保真原型仓库: ${REPO_NAME}"

git init -b main
git add .
git commit -m "feat: 初始化 PAI 智研高保真交互原型并配置 GitHub Pages" || true

if command -v gh >/dev/null 2>&1; then
  echo "==> 检测到 GitHub CLI (gh)，正在创建远程仓库并自动推送..."
  gh repo create "${REPO_NAME}" --public --source=. --remote=origin --push
  OWNER=$(gh api user -q .login)
  gh api -X POST "repos/${OWNER}/${REPO_NAME}/pages" -f build_type=workflow >/dev/null 2>&1 || true
  echo ""
  echo "============================================================"
  echo "部署已触发！约 30~60 秒后可直接将以下 HTML 链接发给团队："
  echo "  https://${OWNER}.github.io/${REPO_NAME}/"
  echo "  项目总览直达: https://${OWNER}.github.io/${REPO_NAME}/#overview"
  echo "  对话工作台直达: https://${OWNER}.github.io/${REPO_NAME}/#studio"
  echo "============================================================"
else
  echo "提示: 未检测到 gh 命令。请先在 https://github.com/new 创建公开仓库 ${REPO_NAME}，然后执行："
  echo "  git remote add origin https://github.com/<你的用户名>/${REPO_NAME}.git"
  echo "  git push -u origin main"
fi
