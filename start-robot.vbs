Set fso = CreateObject("Scripting.FileSystemObject")
Set shell = CreateObject("WScript.Shell")
appDir = fso.GetParentFolderName(WScript.ScriptFullName)
electronExe = appDir & "\node_modules\electron\dist\electron.exe"
If fso.FileExists(electronExe) Then
  shell.CurrentDirectory = appDir
  shell.Run """" & electronExe & """ .", 0, False
Else
  shell.CurrentDirectory = appDir
  shell.Run "cmd /c npm start", 1, False
End If
