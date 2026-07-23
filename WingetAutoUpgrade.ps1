
$StateChangeClass = Get-CimClass -Namespace "ROOT\Microsoft\Windows\TaskScheduler" -ClassName "MSFT_TaskSessionStateChangeTrigger"

$UnlockTrigger = New-CimInstance -CimClass $StateChangeClass -Property @{ 
    StateChange = 8 
} -ClientOnly

$LogonTrigger = New-ScheduledTaskTrigger -AtLogon

$WingetCommand = Get-Command "winget.exe"

$TaskAction = New-ScheduledTaskAction -Execute $WingetCommand.Source -Argument "upgrade --all --force --silent --accept-source-agreements --accept-package-agreements --disable-interactivity"

$TaskPrincipal = New-ScheduledTaskPrincipal -GroupId "BUILTIN\Administrators" -RunLevel Highest

Register-ScheduledTask -TaskName "WingetAutoUpgrade" -Trigger $LogonTrigger, $UnlockTrigger -Action $TaskAction -Principal $TaskPrincipal -Force
