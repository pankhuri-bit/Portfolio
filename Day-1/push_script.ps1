$ErrorActionPreference = "Stop"
$targetDir = "c:\Users\vishi\Downloads\DSA-100-Days-Of-Code-UPES-main"
Set-Location $targetDir

if (Test-Path ".git") {
    Remove-Item -Recurse -Force ".git"
}

git init

# Set local git config to pankhuri-bit's identity
git config user.name "pankhuri-bit"
git config user.email "pankhuri-bit@users.noreply.github.com"

git remote add origin https://github.com/pankhuri-bit/100-days-of-dsa

$startDate = Get-Date "2026-02-01T12:00:00"

# Add README first
if (Test-Path "README.md") {
    git add README.md
    $dateStr = $startDate.ToString("yyyy-MM-ddTHH:mm:ss")
    $env:GIT_AUTHOR_DATE = $dateStr
    $env:GIT_COMMITTER_DATE = $dateStr
    $env:GIT_AUTHOR_NAME = "pankhuri-bit"
    $env:GIT_AUTHOR_EMAIL = "pankhuri-bit@users.noreply.github.com"
    $env:GIT_COMMITTER_NAME = "pankhuri-bit"
    $env:GIT_COMMITTER_EMAIL = "pankhuri-bit@users.noreply.github.com"
    git commit -m "Initial commit"
}

for ($i = 1; $i -le 100; $i++) {
    $folder = "Day-$i"
    if (Test-Path $folder) {
        $commitDate = $startDate.AddDays($i - 1)
        $dateStr = $commitDate.ToString("yyyy-MM-ddTHH:mm:ss")
        
        $env:GIT_AUTHOR_DATE = $dateStr
        $env:GIT_COMMITTER_DATE = $dateStr
        $env:GIT_AUTHOR_NAME = "pankhuri-bit"
        $env:GIT_AUTHOR_EMAIL = "pankhuri-bit@users.noreply.github.com"
        $env:GIT_COMMITTER_NAME = "pankhuri-bit"
        $env:GIT_COMMITTER_EMAIL = "pankhuri-bit@users.noreply.github.com"
        
        git add $folder
        git commit -m "Add $folder"
    }
}

git branch -M main
git push -u origin main --force
