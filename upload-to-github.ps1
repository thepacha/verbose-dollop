# Complete GitHub Upload Script for Revu QA AI
# Run this AFTER Git is installed

param(
    [Parameter(Mandatory=$true)]
    [string]$GitHubUsername,
    
    [Parameter(Mandatory=$true)]
    [string]$RepositoryName
)

Write-Host "🚀 Uploading Revu QA AI to GitHub..." -ForegroundColor Cyan
Write-Host ""

# Check if Git is installed
try {
    $gitVersion = git --version 2>&1
    Write-Host "✓ Git found: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Git is not installed!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install Git first:" -ForegroundColor Yellow
    Write-Host "1. Download from: https://git-scm.com/download/win" -ForegroundColor White
    Write-Host "2. Or run: winget install --id Git.Git -e --source winget" -ForegroundColor White
    Write-Host "3. Restart PowerShell after installation" -ForegroundColor White
    exit 1
}

# Check if already a git repository
if (Test-Path .git) {
    Write-Host "⚠️  Git repository already initialized" -ForegroundColor Yellow
    Write-Host "Continuing with existing repository..." -ForegroundColor Yellow
} else {
    # Initialize git repository
    Write-Host "📦 Initializing git repository..." -ForegroundColor Cyan
    git init
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ Failed to initialize git repository" -ForegroundColor Red
        exit 1
    }
}

# Add all files
Write-Host "📝 Adding files to git..." -ForegroundColor Cyan
git add .
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Failed to add files" -ForegroundColor Red
    exit 1
}

# Check if there are changes to commit
$status = git status --porcelain
if ([string]::IsNullOrWhiteSpace($status)) {
    Write-Host "ℹ️  No changes to commit (repository is up to date)" -ForegroundColor Yellow
} else {
    # Create initial commit
    Write-Host "💾 Creating initial commit..." -ForegroundColor Cyan
    git commit -m "Initial commit: Revu QA AI app"
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ Failed to create commit" -ForegroundColor Red
        exit 1
    }
}

# Set branch to main
Write-Host "🌿 Setting branch to main..." -ForegroundColor Cyan
git branch -M main
if ($LASTEXITCODE -ne 0) {
    Write-Host "⚠️  Could not rename branch (may already be main)" -ForegroundColor Yellow
}

# Add remote
$remoteUrl = "https://github.com/$GitHubUsername/$RepositoryName.git"
Write-Host "🔗 Adding remote origin: $remoteUrl" -ForegroundColor Cyan

# Remove existing remote if it exists
git remote remove origin 2>$null

# Add new remote
git remote add origin $remoteUrl
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Failed to add remote" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "✅ Repository is ready to push!" -ForegroundColor Green
Write-Host ""
Write-Host "📋 IMPORTANT: Create the repository on GitHub first:" -ForegroundColor Cyan
Write-Host "   1. Go to: https://github.com/new" -ForegroundColor White
Write-Host "   2. Repository name: $RepositoryName" -ForegroundColor White
Write-Host "   3. DO NOT initialize with README, .gitignore, or license" -ForegroundColor White
Write-Host "   4. Click 'Create repository'" -ForegroundColor White
Write-Host ""
Write-Host "Then run this command to push:" -ForegroundColor Cyan
Write-Host "   git push -u origin main" -ForegroundColor Yellow
Write-Host ""
Write-Host "💡 Authentication tip:" -ForegroundColor Cyan
Write-Host "   Use a Personal Access Token (not password)" -ForegroundColor White
Write-Host "   Create one at: https://github.com/settings/tokens" -ForegroundColor White
Write-Host "   Select scope: 'repo'" -ForegroundColor White
Write-Host ""

$pushNow = Read-Host "Would you like to push now? (y/n)"
if ($pushNow -eq "y" -or $pushNow -eq "Y") {
    Write-Host "🚀 Pushing to GitHub..." -ForegroundColor Cyan
    git push -u origin main
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "✅ Successfully uploaded to GitHub!" -ForegroundColor Green
        Write-Host "   View at: https://github.com/$GitHubUsername/$RepositoryName" -ForegroundColor Cyan
    } else {
        Write-Host ""
        Write-Host "❌ Push failed. Make sure:" -ForegroundColor Red
        Write-Host "   1. Repository exists on GitHub" -ForegroundColor White
        Write-Host "   2. You have correct credentials/token" -ForegroundColor White
        Write-Host "   3. You have permission to push" -ForegroundColor White
    }
}

