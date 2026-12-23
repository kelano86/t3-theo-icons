<#
.SYNOPSIS
  Puts a Theo icon on your T3 Code shortcuts (Windows), or puts the original back.
.EXAMPLE
  .\install.ps1 still-thinking
.EXAMPLE
  .\install.ps1 -Reset
#>
param(
  [Parameter(Position = 0)]
  [ValidateSet('lgtm', 'read-the-diff', 'still-thinking', 'yolo-mode', 'prod-is-down', 'rate-limited', 'out-of-office')]
  [string]$Icon,
  [switch]$Reset,
  # Folders to look for T3 Code shortcuts in. The defaults cover the taskbar, Start menu and desktop.
  [string[]]$Folder = @(
    "$env:APPDATA\Microsoft\Internet Explorer\Quick Launch\User Pinned\TaskBar",
    "$env:APPDATA\Microsoft\Windows\Start Menu\Programs",
    [Environment]::GetFolderPath('Desktop')
  )
)
$ErrorActionPreference = 'Stop'
if (-not $Icon -and -not $Reset) { throw 'Pick an icon, e.g. .\install.ps1 still-thinking, or use -Reset.' }

$links = @(Get-ChildItem $Folder -Filter 'T3 Code*.lnk' -ErrorAction SilentlyContinue)
if (-not $links) { throw 'No T3 Code shortcut found. Pin T3 Code to your taskbar first.' }

if (-not $Reset) {
  # Keep a copy outside this folder, so the icon survives if you delete the download.
  $store = Join-Path $env:USERPROFILE '.t3-theo-icons'
  New-Item -ItemType Directory -Force $store | Out-Null
  $ico = Join-Path $store "$Icon.ico"
  Copy-Item (Join-Path $PSScriptRoot "icons\ico\$Icon.ico") $ico -Force
}

$shell = New-Object -ComObject WScript.Shell
foreach ($l in $links) {
  $s = $shell.CreateShortcut($l.FullName)
  $s.IconLocation = if ($Reset) { "$($s.TargetPath),0" } else { "$ico,0" }
  $s.Save()
  Write-Host "Updated $($l.FullName)"
}
try { & "$env:SystemRoot\System32\ie4uinit.exe" -show } catch {}
Write-Host 'Done. If the taskbar still shows the old icon, unpin T3 Code and pin it again, or sign out and in.'
