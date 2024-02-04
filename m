From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cavalier: 2023.01.29 -> 2024.1.0, refactor
Date: Sun, 04 Feb 2024 15:54:31 +0000
Message-ID: <285967.c1925802890@nixpkgs.nixlore.dev>
In-Reply-To: <285967@nixpkgs.nixlore.dev>
References: <285967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285967#issuecomment-1925802890
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't managed to get this to work:
```
✗  nix run github:zendo/nixpkgs/upd/cavalier#cavalier  

(process:19445): Adwaita-WARNING **: 17:51:47.077: Using GtkSettings:gtk-application-prefer-dark-theme with libadwaita is unsupported. Please use AdwStyleManager:color-scheme instead.
[AURA] Listening to commands.
UnhandledException - unhandled exception: System.ComponentModel.Win32Exception (2): An error occurred trying to start process 'cava' with working directory '/home/username/nixpkgs'. No such file or directory
   at System.Diagnostics.Process.ForkAndExecProcess(ProcessStartInfo startInfo, String resolvedFilename, String[] argv, String[] envp, String cwd, Boolean setCredentials, UInt32 userId, UInt32 groupId, UInt32[] groups, Int32& stdinFd, Int32& stdoutFd, Int32& stderrFd, Boolean usesTerminal, Boolean throwOnNoExec)
   at System.Diagnostics.Process.StartCore(ProcessStartInfo startInfo)
   at NickvisionCavalier.Shared.Models.CAVA.Restart() in /build/source/NickvisionCavalier.Shared/Models/CAVA.cs:line 99
   at NickvisionCavalier.Shared.Controllers.DrawingViewController..ctor() in /build/source/NickvisionCavalier.Shared/Controllers/DrawingViewController.cs:line 23
   at NickvisionCavalier.GNOME.Views.MainWindow..ctor(Builder builder, MainWindowController controller, Application application) in /build/source/NickvisionCavalier.GNOME/Views/MainWindow.cs:line 46
   at NickvisionCavalier.GNOME.Views.MainWindow..ctor(MainWindowController controller, Application application) in /build/source/NickvisionCavalier.GNOME/Views/MainWindow.cs:line 128
   at NickvisionCavalier.GNOME.Program.OnActivate(Application sedner, EventArgs e) in /build/source/NickvisionCavalier.GNOME/Program.cs:line 105
   at GObject.Signal`1.<>c__DisplayClass11_0.<Connect>b__0(Value returnValue, Value[] parameters)
   at GObject.Closure.InternalCallback(IntPtr closure, IntPtr returnValuePtr, UInt32 nParamValues, ValueData[] paramValuesData, IntPtr invocationHint, IntPtr userData)

```
