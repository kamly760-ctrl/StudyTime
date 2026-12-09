; Inno Setup script for StudyTime
#define MyAppName "StudyTime"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "StudyTime"
#define MyAppExeName "StudyTime.exe"

[Setup]
AppId={{B4D8C2A1-6E37-4F59-9C21-7A3D5E8B104F}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={localappdata}\Programs\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputDir=installer-output
OutputBaseFilename=StudyTime-Setup-1.0.0
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
UninstallDisplayIcon={app}\{#MyAppExeName}

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a &desktop shortcut"; GroupDescription: "Additional shortcuts:"; Flags: unchecked

[Files]
Source: "dist\StudyTime\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\StudyTime"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\StudyTime"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "Launch StudyTime"; Flags: postinstall nowait skipifsilent
