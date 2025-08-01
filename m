From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.1.14
Date: Fri, 01 Aug 2025 07:29:40 +0000
Message-ID: <420035.c3143436051@nixpkgs.nixlore.dev>
In-Reply-To: <420035@nixpkgs.nixlore.dev>
References: <420035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420035#issuecomment-3143436051
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

first non-beta release (2.0.1.2) currently failing with
```
./result/bin/pixieditor
Unhandled exception. System.IO.FileNotFoundException: Could not load file or assembly 'DeviceId, Version=6.9.0.0, Culture=neutral, PublicKeyToken=f755c371b5c59c52'. The system cannot find the file specified.

File name: 'DeviceId, Version=6.9.0.0, Culture=neutral, PublicKeyToken=f755c371b5c59c52'
   at PixiEditor.Linux.LinuxOperatingSystem..ctor()
   at PixiEditor.Initialization.ClassicDesktopEntry.GetActiveOperatingSystem()
   at PixiEditor.Initialization.ClassicDesktopEntry.InitOperatingSystem()
   at PixiEditor.Initialization.ClassicDesktopEntry.Start(Object sender, ControlledApplicationLifetimeStartupEventArgs e)
   at Avalonia.Controls.ApplicationLifetimes.ClassicDesktopStyleApplicationLifetime.SetupCore(String[] args)
   at Avalonia.Controls.ApplicationLifetimes.ClassicDesktopStyleApplicationLifetime.StartCore(String[] args)
   at Avalonia.Controls.ApplicationLifetimes.ClassicDesktopStyleApplicationLifetime.Start(String[] args)
   at Avalonia.ClassicDesktopStyleApplicationLifetimeExtensions.StartWithClassicDesktopLifetime(AppBuilder builder, String[] args, Action`1 lifetimeBuilder)
   at PixiEditor.Desktop.Program.Main(String[] args)
fish: Job 1, './result/bin/pixieditor' terminated by signal SIGABRT (Abort)
```

with the current package code
