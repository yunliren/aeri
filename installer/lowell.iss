#define AppName "Aeri Lowell"
#define AppVersion "0.5.1"
#define AppExe "ytm-rs.exe"

[Setup]
AppId={{2008F601-A656-4F8D-BE95-52B8E291154A}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher=yunliren
AppPublisherURL=https://github.com/yunliren/aeri
AppSupportURL=https://github.com/yunliren/aeri
DefaultDirName={localappdata}\Programs\Aeri Lowell Desktop
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
AllowNoIcons=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
OutputBaseFilename=aeri-lowell-0.5.1-windows-x64-setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
SetupIconFile=..\assets\icon\icon.ico
UninstallDisplayIcon={app}\{#AppExe}
CloseApplications=yes

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "..\target\release\{#AppExe}"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "portable.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\assets\icon\variants\*.ico"; DestDir: "{app}\icons"; Flags: ignoreversion
Source: "..\packaging\lowell\data\app.ron"; DestDir: "{app}\data"; Flags: onlyifdoesntexist uninsneveruninstall
Source: "..\packaging\lowell\data\themes\lowell-green.json"; DestDir: "{app}\data\themes"; Flags: ignoreversion

[Icons]
Name: "{group}\{#AppName}"; Filename: "{app}\{#AppExe}"; WorkingDir: "{app}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExe}"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExe}"; Description: "{cm:LaunchProgram,{#AppName}}"; Flags: postinstall unchecked nowait skipifsilent
