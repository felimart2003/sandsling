$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
foreach ($tool in @('git', 'gh')) {
    if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) { throw "Install $tool first." }
}
gh auth status
if ($LASTEXITCODE -ne 0) {
    gh auth login --web
    if ($LASTEXITCODE -ne 0) { throw 'GitHub sign-in did not finish.' }
}
$owner = (gh api user --jq .login)
if ($LASTEXITCODE -ne 0) { throw 'Could not identify the signed-in user.' }
$repo = "$owner/sandsling"
gh repo view $repo --json name --jq .name 2>$null
if ($LASTEXITCODE -eq 0) { throw "Repository $repo already exists. Review it before publishing." }
git init -b main
if ($LASTEXITCODE -ne 0) { throw 'Git initialization failed.' }
git add .
$userId = (gh api user --jq .id)
if ($LASTEXITCODE -ne 0) { throw 'Could not identify the signed-in user ID.' }
git -c "user.name=$owner" -c "user.email=$userId+$owner@users.noreply.github.com" commit -m 'Publish Sandsling game'
if ($LASTEXITCODE -ne 0) { throw 'Git commit failed.' }
gh repo create $repo --public --source . --remote origin --push --description 'One-button sand-dune slingshot arcade game'
if ($LASTEXITCODE -ne 0) { throw 'Repository creation or push failed.' }
$site = "https://$owner.github.io/sandsling/"
gh api --method POST "repos/$repo/pages" -f build_type=workflow
if ($LASTEXITCODE -ne 0) { Write-Warning 'Enable Pages with GitHub Actions in repository settings if needed.' }
gh repo edit $repo --homepage $site
gh workflow run publish.yml --repo $repo
Write-Host "Website: $site"
Write-Host "Actions: https://github.com/$repo/actions"
Write-Host "APK: https://github.com/$repo/releases/download/latest/sandsling.apk"
