#!/bin/bash

set -e

BRANCH="workshop/change-readme"

echo "================================"
echo " AWS Git 5-Minute Challenge"
echo "================================"

# 1. Check Git repository
if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "Error: This folder is not a Git repository."
    exit 1
fi

# 2. Check README
if [ ! -f README.md ]; then
    echo "# AWS Student Builder Workshop" > README.md
    echo "Learning Git and GitHub." >> README.md
fi

# 3. Create and switch to branch
if git show-ref --verify --quiet "refs/heads/$BRANCH"; then
    git switch "$BRANCH"
else
    git switch -c "$BRANCH"
fi

# 4. Make one change
if ! grep -q "Learning Git and GitHub." README.md; then
    echo "" >> README.md
    echo "Learning Git and GitHub." >> README.md
fi

# 5. Stage changes
git add README.md

# 6. Review changes
echo "Checking staged changes..."
git diff --staged

# 7. Commit changes
if ! git diff --cached --quiet; then
    git commit -m "Update workshop README"
else
    echo "No new changes to commit."
fi

# 8. Switch to main
git switch main

# 9. Merge feature branch
git merge "$BRANCH"

# 10. Publish to GitHub
if git remote get-url origin >/dev/null 2>&1; then
    git push origin main
else
    echo "No GitHub remote named origin configured."
fi

# 11. Final status
echo "================================"
echo "Challenge completed!"
echo "================================"
git status