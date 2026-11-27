param([string[]]$Computers = @(), [string]$Ou)
Invoke-Op {
    $targets = Get-SysadminTargets -Computers $Computers -Ou $Ou -Kind Workstation
    Invoke-SysadminCatalogFanout -Computers $targets -Script {
        [pscustomobject]@{ lines = @(quser 2>$null | ForEach-Object { "$_" }) }
    }
}
