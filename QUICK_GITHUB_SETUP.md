# Quick GitHub Upload Guide

## Step 1: Install Git

**Option A - Download manually:**
1. Go to https://git-scm.com/download/win
2. Download and install Git
3. Restart PowerShell

**Option B - Use winget (if available):**
```powershell
winget install --id Git.Git -e --source winget
```
Then restart PowerShell.

## Step 2: Initialize and Commit

After Git is installed, run these commands in PowerShell:

```powershell
# Navigate to your project (if not already there)
cd C:\Users\notebook\Downloads\Revu

# Initialize git repository
git init

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: Revu QA AI app"

# Set default branch to main
git branch -M main
```

## Step 3: Create GitHub Repository

1. Go to https://github.com/new
2. Repository name: `revu-qa-ai` (or any name you prefer)
3. **IMPORTANT:** Do NOT check "Add a README file" or "Add .gitignore"
4. Click "Create repository"

## Step 4: Connect and Push

After creating the repository, GitHub will show you commands. Use these:

```powershell
# Replace YOUR_USERNAME and REPO_NAME with your actual GitHub username and repo name
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git

# Push to GitHub
git push -u origin main
```

**Authentication:**
- If prompted for credentials, use a **Personal Access Token** (not your password)
- Create one at: https://github.com/settings/tokens
- Select scope: `repo` (full control of private repositories)
- Copy the token and use it as your password when prompted

## Alternative: Use GitHub Desktop

If you prefer a GUI:
1. Download GitHub Desktop: https://desktop.github.com/
2. Sign in with your GitHub account
3. File → Add Local Repository → Select this folder
4. Publish repository to GitHub

---

**Your project is ready!** All files are prepared and `.gitignore` is set up correctly.

