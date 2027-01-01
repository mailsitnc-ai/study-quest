; Windows installer for Study Quest. Installs for the current user only (no admin password), adds Start menu and
; desktop shortcuts, and an uninstaller. Saved progress lives in %APPDATA% and is never touched.
Unicode true
!include "MUI2.nsh"
!define KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\StudyQuest"
Name "Study Quest"
OutFile "..\Study-Quest-Windows-Setup.exe"
InstallDir "$LOCALAPPDATA\Programs\Study Quest"
RequestExecutionLevel user
SetCompressor /SOLID lzma
!define MUI_ICON "..\icon.ico"
!define MUI_UNICON "..\icon.ico"
!define MUI_FINISHPAGE_RUN "$INSTDIR\Study Quest.exe"
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"

Section
  SetOutPath "$INSTDIR"
  File /r "..\dist\Study Quest-win32-x64\*.*"
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  CreateShortcut "$SMPROGRAMS\Study Quest.lnk" "$INSTDIR\Study Quest.exe"
  CreateShortcut "$DESKTOP\Study Quest.lnk" "$INSTDIR\Study Quest.exe"
  WriteRegStr HKCU "${KEY}" "DisplayName" "Study Quest"
  WriteRegStr HKCU "${KEY}" "DisplayVersion" "${VERSION}"
  WriteRegStr HKCU "${KEY}" "DisplayIcon" "$INSTDIR\Study Quest.exe"
  WriteRegStr HKCU "${KEY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
SectionEnd

Section "Uninstall"
  Delete "$SMPROGRAMS\Study Quest.lnk"
  Delete "$DESKTOP\Study Quest.lnk"
  RMDir /r "$INSTDIR"
  DeleteRegKey HKCU "${KEY}"
SectionEnd
