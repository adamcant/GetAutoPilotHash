Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned

if (-not (Get-Command Get-WindowsAutoPilotInfo -ErrorAction SilentlyContinue)) {
    Install-Script -Name Get-WindowsAutoPilotInfo -Force
}

$outputPath = "$env:USERPROFILE\Documents\AutoPilotHWID.csv"

Get-WindowsAutoPilotInfo.ps1 -OutputFile $outputPath

Write-Host "Autopilot hardware hash saved to: $outputPath"
