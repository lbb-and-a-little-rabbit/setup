; 完整可编译的 Inno Setup 脚本
#define MyAppName "邵小快病毒"
#define MyAppVersion "1.5"
#define MyAppPublisher "gxyz"
#define MyAppURL "https://www.example.com/"
#define MyAppExeName "小快无限增生.vbs"
#define MyAppIcon "小快.ico"

[Setup]
AppId={{264042B9-AF63-4999-8505-0093F233CB06}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}
DefaultDirName={autopf}\{#MyAppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputBaseFilename=邵小快病毒
SetupIconFile=D:\Desktop\小快.ico
SolidCompression=yes
WizardStyle=modern dark windows11

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
; 拷贝主程序到安装目录
Source: "D:\Desktop\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion
; 拷贝图标文件到安装目录，保证快捷方式能正常显示
Source: "D:\Desktop\{#MyAppIcon}"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
; 开始菜单快捷方式
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\{#MyAppIcon}"
; 桌面快捷方式
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\{#MyAppIcon}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: shellexec postinstall skipifsilent
