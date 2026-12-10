; Inno Setup 6 installer script for Zalux (Windows x64 user-level install — zero UAC required)
; Installed into %LOCALAPPDATA%\Programs\Zalux so the built-in Rust auto-updater can swap binaries
; seamlessly without Administrator elevation prompts.

#ifndef MyAppVersion
  #define MyAppVersion "1.0.0"
#endif

[Setup]
AppId={{8E94C33A-6D82-4B79-9F45-3B19D4E8A710}
AppName=ABA Talk
AppVersion={#MyAppVersion}
AppVerName=ABA Talk {#MyAppVersion}
AppPublisher=Zalux Contributors
AppPublisherURL=https://github.com/ducnam87aba/zalux
AppSupportURL=https://github.com/ducnam87aba/zalux/issues
AppUpdatesURL=https://github.com/ducnam87aba/zalux/releases
DefaultDirName={autopf}\ABA Talk
DefaultGroupName=ABA Talk
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir=..\..\dist
OutputBaseFilename=ABA-Talk-Setup-x64
SetupIconFile=..\..\assets\aba-talk.ico
UninstallDisplayIcon={app}\zalux-r.exe
UninstallDisplayName=ABA Talk
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "..\..\target\release\zalux-r.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\..\assets\aba-talk.ico"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\..\assets\aba-talk.png"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\ABA Talk"; Filename: "{app}\zalux-r.exe"; IconFilename: "{app}\aba-talk.ico"
Name: "{autodesktop}\ABA Talk"; Filename: "{app}\zalux-r.exe"; IconFilename: "{app}\aba-talk.ico"; Tasks: desktopicon

[Run]
Filename: "{app}\zalux-r.exe"; Description: "{cm:LaunchProgram,ABA Talk}"; Flags: nowait postinstall skipifsilent
