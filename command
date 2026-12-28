# Complete Git, GitHub, CI/CD and GitHub Actions Commands Cheat Sheet
# Here is a practical command reference from beginner to advanced level, with examples for your React + Node.js Task Tracker project.
# 1. Git installation and configuration
# Command	Purpose
# git --version	Check Git version
# "git config --global user.name ""Mallikarjun"""	Set username
# "git config --global user.email ""email@example.com"""	Set email
# git config --list	View all configurations
# git config --global --list	View global configurations
# git config --global init.defaultBranch main	Set default branch
# "git config --global core.editor ""code --wait"""	Set VS Code as editor
# git config --unset user.name	Remove a local configuration
# git help	Git help
# git help commit	Commit documentation
# 2. Repository commands
# Command	Purpose
# git init	Initialize Git
# git init my-project	Create repository
# git clone URL	Clone repository
# git clone URL my-folder	Clone into a named folder
# git status	Check repository status
# git status -sb	Short status
# git rev-parse --show-toplevel	Show repository root
# git ls-files	List tracked files
# git ls-files --others --exclude-standard	List untracked, non-ignored files
# 3. Git add and commit commands
# Command	Purpose
# git add .	Stage all changes in current directory
# git add -A	Stage all changes across repository
# git add filename	Stage specific file
# git add src/	Stage a directory
# git add -p	Interactively stage changes
# "git commit -m ""message"""	Commit changes
# git commit	Commit using editor
# "git commit -am ""message"""	Stage modified tracked files and commit
# git commit --amend	Modify previous commit
# git commit --amend --no-edit	Amend without changing message
# git log	View history
# git log --oneline	Compact history
# git log --graph --oneline --all	Visual branch history
# git show	Show latest commit
# git show COMMIT_ID	Show specific commit
# Note: git commit -am does not automatically stage new untracked files.
# 4. Git branch commands
# Command	Purpose
# git branch	List local branches
# git branch -a	List all branches
# git branch -r	List remote branches
# git branch feature/login	Create branch
# git switch main	Switch branch
# git switch -c feature/login	Create and switch branch
# git checkout main	Switch branch (older syntax)
# git checkout -b feature/login	Create and switch branch
# git branch -d feature/login	Delete merged branch
# git branch -D feature/login	Force-delete branch
# git branch -m old-name new-name	Rename branch
# git branch -M main	Force rename current branch
# git switch -	Switch to previous branch
# 5. Git merge and rebase commands
# Command	Purpose
# git merge feature/login	Merge feature branch
# git merge --no-ff feature/login	Create merge commit
# git merge --abort	Abort merge
# git rebase main	Rebase current branch onto main
# git rebase -i HEAD~3	Interactive rebase last 3 commits
# git rebase --continue	Continue rebase
# git rebase --abort	Abort rebase
# git rebase --skip	Skip current commit during rebase
# Example workflow:
# git switch main
# git pull origin main

# git switch -c feature/task-filter

# # Develop your feature

# git add .
# git commit -m "Add task filtering"

# git switch main
# git merge feature/task-filter

# git push origin main


# In a company, normally merge through a reviewed Pull Request rather than pushing directly to protected main.
# 6. Git remote and GitHub commands
# Command	Purpose
# git remote -v	View remote URLs
# git remote add origin URL	Add remote
# git remote set-url origin URL	Change remote URL
# git remote remove origin	Remove remote
# git remote rename origin upstream	Rename remote
# git fetch origin	Download remote updates
# git fetch --all	Fetch all remotes
# git pull origin main	Pull main branch
# git push origin main	Push main branch
# git push -u origin main	Push and set upstream
# git push origin feature/login	Push feature branch
# git push --all origin	Push all local branches
# git push origin --delete feature/login	Delete remote branch
# git push --tags	Push all tags
# GitHub repository first-time setup
# cd task-tracker

# git init

# git add .

# git commit -m "Initial commit"

# git branch -M main

# git remote add origin https://github.com/username/task-tracker.git

# git push -u origin main


# 7. Git undo and restore commands
# Use carefully
# Command	Purpose
# git restore filename	Discard unstaged changes
# git restore .	Discard all unstaged changes
# git restore --staged filename	Unstage file
# git reset HEAD filename	Unstage file
# git reset --soft HEAD~1	Undo last commit, keep staged changes
# git reset --mixed HEAD~1	Undo last commit, keep changes unstaged
# git reset --hard HEAD~1	Undo last commit and discard changes
# git revert COMMIT_ID	Reverse a commit safely with a new commit
# git clean -n	Preview untracked files to delete
# git clean -f	Delete untracked files
# git clean -fd	Delete untracked files and directories
# git stash	Temporarily save changes
# git stash -u	Stash including untracked files
# git stash list	View stashes
# git stash pop	Restore and remove latest stash
# git stash apply	Restore without removing stash
# git stash drop	Delete latest stash
# git stash clear	Delete all stashes
# Practical stash example
# You are working on the login feature, but your manager asks you to fix a production bug.
# git stash

# git switch main

# git pull origin main

# git switch -c fix/production-bug

# # Fix the issue

# git add .
# git commit -m "Fix production bug"

# git switch feature/login

# git stash pop


# 8. Git diff and history commands
# Command	Purpose
# git diff	Unstaged changes
# git diff --staged	Staged changes
# git diff HEAD	All changes since HEAD
# git diff main	Compare current branch with main
# git diff main..feature/login	Compare branch tips
# git diff --stat	Change summary
# git log -5	Last five commits
# "git log --author=""Mallikarjun"""	Filter by author
# "git log --since=""1 week ago"""	Recent commits
# git log -- filename	File history
# git blame filename	Show who changed each line
# git show HEAD~1	Previous commit
# git reflog	View recent HEAD movements
# 9. Git tag and release commands
# Command	Purpose
# git tag	List tags
# git tag v1.0.0	Create lightweight tag
# "git tag -a v1.0.0 -m ""First release"""	Create annotated tag
# git show v1.0.0	View tag
# git push origin v1.0.0	Push specific tag
# git push --tags	Push all tags
# git tag -d v1.0.0	Delete local tag
# git push origin --delete v1.0.0	Delete remote tag
# Example release:
# git switch main

# git pull origin main

# git tag -a v1.0.0 -m "Task Tracker first release"

# git push origin v1.0.0


# 10. GitHub CLI commands
# GitHub CLI (gh) allows you to manage GitHub from your terminal.

# Install:
# Download GitHub CLICheck version:
# gh --version


# Command	Purpose
# gh auth login	Authenticate
# gh auth status	Check authentication
# gh auth logout	Logout
# gh repo create	Create repository
# gh repo clone OWNER/REPO	Clone repository
# gh repo view	View repository
# gh repo fork	Fork repository
# gh repo list	List repositories
# gh issue list	List issues
# gh issue create	Create issue
# gh issue view 10	View issue
# gh pr list	List Pull Requests
# gh pr create	Create Pull Request
# gh pr view 10	View PR
# gh pr checkout 10	Checkout PR branch
# gh pr review 10 --approve	Approve PR
# gh pr merge 10	Merge PR
# gh pr close 10	Close PR
# gh release list	List releases
# gh release create v1.0.0	Create release
# Practical Pull Request workflow
# git switch -c feature/dashboard

# git add .

# git commit -m "Add dashboard"

# git push -u origin feature/dashboard

# gh pr create --base main --head feature/dashboard --title "Add dashboard" --body "Implemented dashboard functionality."

# gh pr view

# gh pr merge


# 11. GitHub Actions commands
# GitHub Actions workflows are primarily configured using YAML, not Git commands.

# However, GitHub CLI provides commands to manage and inspect workflows.

# Install and authenticate:
# gh auth login


# Workflow commands
# Command	Purpose
# gh workflow list	List workflows
# gh workflow view	View workflow
# gh workflow view ci.yml	View specific workflow
# gh workflow run ci.yml	Manually trigger workflow
# gh workflow enable ci.yml	Enable workflow
# gh workflow disable ci.yml	Disable workflow
# gh run list	List workflow runs
# gh run view	View latest run
# gh run view RUN_ID	View particular run
# gh run watch	Watch workflow progress
# gh run rerun RUN_ID	Rerun workflow
# gh run rerun RUN_ID --failed	Rerun failed jobs
# gh run cancel RUN_ID	Cancel run
# gh run download RUN_ID	Download workflow artifacts
# gh run view RUN_ID --log	View logs
# Example
# gh workflow list

# gh run list

# gh run view

# gh run watch


# 12. GitHub Actions YAML reference
# These are not terminal commands; they are important YAML keywords.
# YAML keyword	Purpose
# name	Workflow name
# on	Trigger events
# push	Push trigger
# pull_request	PR trigger
# schedule	Scheduled trigger
# workflow_dispatch	Manual trigger
# jobs	Define jobs
# runs-on	Select runner
# steps	Define steps
# uses	Reuse an action
# run	Execute shell command
# with	Pass action inputs
# env	Set environment variables
# secrets	Access secrets
# needs	Set job dependencies
# if	Conditional execution
# strategy	Configure job execution strategy
# matrix	Run multiple configurations
# timeout-minutes	Set job or step timeout
# permissions	Set workflow token permissions
# concurrency	Control overlapping runs
# outputs	Share job outputs
# Important expressions
# ${{ github.ref }}
# ${{ github.sha }}
# ${{ github.actor }}
# ${{ github.repository }}
# ${{ github.event_name }}
# ${{ secrets.MY_SECRET }}
# ${{ vars.MY_VARIABLE }}
# ${{ matrix.node-version }}


# 13. Node.js commands used in CI/CD
# These are especially important for your React and Node.js projects.
# Command	Purpose
# node -v	Node.js version
# npm -v	npm version
# npm init -y	Initialize project
# npm install	Install dependencies
# npm ci	Clean install using lockfile
# npm install express	Install package
# npm install -D vitest	Install development dependency
# npm uninstall express	Uninstall package
# npm update	Update dependencies within allowed ranges
# npm audit	Check known vulnerabilities
# npm audit fix	Apply compatible fixes
# npm run dev	Run development script
# npm start	Run start script
# npm test	Run test script
# npm run build	Build application
# npm run lint	Run lint script
# npm run test:coverage	Run coverage script, if configured
# npm list	List installed packages
# npm outdated	Check outdated packages
# 14. Docker commands used in CI/CD
# Command	Purpose
# docker --version	Docker version
# docker info	Docker system information
# docker pull nginx	Pull image
# docker images	List images
# docker build -t app .	Build image
# docker run app	Run container
# docker run -d -p 5000:5000 app	Run in background with port mapping
# docker ps	Running containers
# docker ps -a	All containers
# docker logs container-name	View logs
# docker logs -f container-name	Follow logs
# docker exec -it container-name sh	Enter container
# docker stop container-name	Stop container
# docker start container-name	Start container
# docker restart container-name	Restart container
# docker rm container-name	Remove container
# docker rmi image-name	Remove image
# docker tag app username/app:v1	Tag image
# docker push username/app:v1	Push image
# docker login	Login to registry
# docker logout	Logout
# docker compose up -d	Start Compose services
# docker compose down	Stop Compose services
# docker compose logs -f	View Compose logs
# docker compose ps	View Compose containers
# docker compose build	Build Compose images
# 15. Troubleshooting commands
# Problem	Command
# Check current branch	git branch --show-current
# No commits yet	git status
# Wrong remote URL	git remote set-url origin URL
# Push rejected	git pull --rebase origin main
# Resolve conflict	git status
# Recover previous commit reference	git reflog
# Find commit details	git show COMMIT_ID
# Check ignored files	git status --ignored
# Test ignore rule	git check-ignore -v filename
# Check Git configuration	git config --list
# Inspect remote branches	git branch -r
# Verify workflow failure	gh run view RUN_ID --log
# 16. Complete daily Git workflow – Save this
# These are the commands you will use most often in a software company.
# Daily developer workflow
# Copy-ready command sequence

# # 1. Check current branch
# git branch

# # 2. Switch to main
# git switch main

# # 3. Get latest code
# git pull origin main

# # 4. Create feature branch
# git switch -c feature/task-management

# # 5. Develop your code

# # 6. Check changes
# git status

# # 7. Stage changes
# git add .

# # 8. Commit