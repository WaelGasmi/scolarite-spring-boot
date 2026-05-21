$services = @(
    "admin-service",
    "eureka-discovery-service",
    "gateway-service",
    "etudiant-service",
    "enseignant-service",
    "stage-service",
    "scolarite-service"
)

$jobs = @()
foreach ($svc in $services) {
    $jobs += Start-Job -ScriptBlock {
        param($dir)
        Set-Location $dir
        Write-Host "Starting $dir ..."
        mvn spring-boot:run
    } -ArgumentList "D:\Dev\microservice\workspace\$svc"
}

Write-Host "All services started in background. Press any key to stop all..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
$jobs | Stop-Job
$jobs | Remove-Job
