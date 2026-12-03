# =====================================================
# LAB: STEP-BY-STEP SERVER ADMIN DASHBOARD (AdminToolkit.ps1)
# =====================================================

# Clear the screen to start fresh
Clear-Host

# Create a looping menu so the admin can run multiple tasks
do {

    # 1. Display the Admin Menu Layout
    Write-Host "==================================" -ForegroundColor DarkMagenta
    Write-Host "       SERVER ADMIN TOOLKIT       " -ForegroundColor White
    Write-Host "==================================" -ForegroundColor Cyan
    Write-Host "[1] Check Storage Space (C: Drive)"
    Write-Host "[2] View Top 5 Memory-Hogging Apps"
    Write-Host "[3] Check Status of Spooler (Print) Service"
    Write-Host "[4] Exit Toolkit"
    Write-Host "==================================" -ForegroundColor Cyan

    # 2. Get input from the Administrator
    $Choice = Read-Host "Please select an option (1-4)"

    # 3. Process the choice using a switch statement
    switch ($Choice) {

        "1" {
            Clear-Host
            Write-Host "--- STORAGE SPACE REPORT ---" -ForegroundColor Yellow

            # Grab C: drive info
            Get-CimInstance -ClassName Win32_LogicalDisk `
                -Filter "DeviceID='C:'" |
                Select-Object DeviceID, Size, FreeSpace

            Pause
        }

        "2" {
            Clear-Host
            Write-Host "--- TOP MEMORY APPS ---" -ForegroundColor Yellow

            Get-Process |
                Sort-Object WorkingSet -Descending |
                Select-Object -First 5 Name,
                @{Name="Memory(MB)";Expression={[math]::Round($_.WorkingSet/1MB,2)}}

            Pause
        }

        "3" {
            Clear-Host
            Write-Host "--- PRINTER SERVICE STATUS ---" -ForegroundColor Yellow

            Get-Service -Name "Spooler"

            Pause
        }

        "4" {
            Write-Host "Exiting Toolkit..." -ForegroundColor Green
        }

        Default {
            Write-Host "Invalid selection. Please choose 1-4." -ForegroundColor Red
            Pause
        }
    }

} while ($Choice -ne "4")