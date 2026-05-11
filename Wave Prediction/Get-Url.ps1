# PowerShell script to fetch a URL using curl (Invoke-WebRequest)
# USAGE: .\Get-Url.ps1 "https://example.com"

param (
    [Parameter(Mandatory = $true)]
    [string]$Url
)

try {
    # Validate URL format
    if (-not ($Url -match '^https?://')) {
        throw "Invalid URL format. Must start with http:// or https://"
    }

    Write-Host "Fetching data from $Url ..." -ForegroundColor Cyan

    # Use Invoke-WebRequest (curl alias in Windows PowerShell)
    $response = Invoke-WebRequest -Uri $Url -UseBasicParsing -TimeoutSec 30

    # Output status code and content length
    Write-Host "Status Code:" $response.StatusCode -ForegroundColor Green
    Write-Host "Content Length:" $response.RawContentLength "bytes" -ForegroundColor Yellow

    # Save content to file
    $outputFile = "output.html"
    $response.Content | Out-File -FilePath $outputFile -Encoding UTF8
    Write-Host "Content saved to $outputFile" -ForegroundColor Magenta

} catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}