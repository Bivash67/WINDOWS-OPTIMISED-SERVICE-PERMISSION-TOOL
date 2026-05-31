:: Request Administrator Privileges
:: =====================================================

net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Requesting Administrator Privileges...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit
)

cls

sc config DiagTrack start= disabled
sc config diagsvc start= disabled
sc config WerSvc start= disabled
sc config PhoneSvc start= disabled
sc config MapsBroker start= disabled
sc config lfsvc start= disabled
sc config SensorService start= disabled
sc config SCardSvr start= disabled
sc config ScDeviceEnum start= disabled
sc config WalletService start= disabled
sc config RemoteRegistry start= disabled
sc config RetailDemo start= disabled
sc config dmwappushservice start= disabled
sc config WMPNetworkSvc start= disabled
sc config Netlogon start= disabled
sc config WbioSrvc start= disabled
sc config Fax start= disabled
sc config XblAuthManager start= disabled
sc config XblGameSave start= disabled
sc config XboxNetApiSvc start= disabled
:: sc config SSDPSRV start= disabled
:: sc config upnphost start= disabled
sc config SEMgrSvc start= disabled
sc config RemoteAccess start= disabled

net stop RemoteAccess /y
net stop DiagTrack /y
net stop diagsvc /y
net stop WerSvc /y
net stop PhoneSvc /y
net stop MapsBroker /y
net stop lfsvc /y
net stop SensorService /y
net stop SCardSvr /y
net stop ScDeviceEnum /y
net stop WalletService /y
net stop RemoteRegistry /y
net stop dmwappushservice /y
net stop WMPNetworkSvc /y
net stop Netlogon /y
net stop WbioSrvc /y
net stop Fax /y
net stop XblAuthManager /y
net stop XblGameSave /y
net stop XboxNetApiSvc /y
:: net stop SSDPSRV /y
:: net stop upnphost /y
net stop SEMgrSvc /y

reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f

reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v DisableWindowsConsumerFeatures /t REG_DWORD /d 1 /f

reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v Enabled /t REG_DWORD /d 0 /f

reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /t REG_DWORD /d 0 /f

reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 0 /f

reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v EnableActivityFeed /t REG_DWORD /d 0 /f

reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v PublishUserActivities /t REG_DWORD /d 0 /f

reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v UploadUserActivities /t REG_DWORD /d 0 /f