# Prompt for input values
$driveLetter = Read-Host "Enter the drive letter (e.g., P)"
$networkPath = Read-Host "Enter the network path (e.g., \\IP-or-Hostname\Folder)"

# Ask whether to use current credentials
$useCurrentCreds = Read-Host "Use current Windows credentials? (Y/N)"

# Set credential based on user input
if ($useCurrentCreds -match '^[Yy]') {
    $credential = $null  # Null credential lets PowerShell use current user context
} else {
    $username = Read-Host "Enter the username (e.g., IP-or-Hostname\user)"
    $password = Read-Host "Enter the password" -AsSecureString
    $credential = New-Object System.Management.Automation.PSCredential ($username, $password)
}

# Try to map the drive
try {
    if ($credential) {
        New-PSDrive -Name $driveLetter -PSProvider FileSystem -Root $networkPath -Credential $credential -Persist -ErrorAction Stop
    } else {
        New-PSDrive -Name $driveLetter -PSProvider FileSystem -Root $networkPath -Persist -ErrorAction Stop
    }
    Write-Host "Drive $driveLetter`: mapped successfully."
} catch {
    Write-Host "Failed to map drive $driveLetter`:`n$($_.Exception.Message)" -ForegroundColor Red
}
