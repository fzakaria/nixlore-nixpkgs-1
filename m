From: "c0d3m0nky" <c0d3m0nky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: doublecmd: Crash when opening Options
Date: Thu, 26 Jun 2025 07:22:22 +0000
Message-ID: <420136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420136
X-GitHub-Login: c0d3m0nky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Getting QT library error and app crash when attempting to open Configuration -> Options

### Steps to reproduce

1. Update channels
2. nixos-rebuild switch --upgrade --use-remote-sudo
3. Run doublecmd
4. Go to Configuration -> Options

### Expected behaviour

Options modal opens

### Screenshots

_No response_

### Relevant log output

```console
SystemLocale en_US
SystemLanguage en
SystemEncoding UTF-8
DefaultSystemCodePage 65001
DefaultFileSystemCodePage 65001
DefaultRTLFileSystemCodePage 65001
Monospace: Hack
Starting GuiMessageQueue
Starting Double Commander
Double Commander 1.1.26 gamma
Revision: Unknown
Commit: Unknown
Build: 2025/06/14
Lazarus: 4.0.0.4
Free Pascal: 3.2.2
Platform: x86_64-Linux-qt5
System: NixOS 25.05 (Warbler)
Desktop Environment: KDE
Widgetset library: Qt 5.15.17
This program is free software released under terms of GNU GPL 2
Copyright (C) 2006-2025 Alexander Koblov
   and contributors (see about dialog)
qt.qpa.wayland: Wayland does not support QWindow::requestActivate()
qt.qpa.wayland: Wayland does not support QWindow::requestActivate()
Executable directory: /nix/store/skjlvkvryg05r8may03rpailvgd8l801-doublecmd-1.1.26/lib/doublecmd/
Configuration directory: /home/berto/.config/doublecmd
Global configuration directory: /nix/store/skjlvkvryg05r8may03rpailvgd8l801-doublecmd-1.1.26/lib/doublecmd/settings/
Loading configuration from /home/berto/.config/doublecmd/
Error loading configuration file /home/berto/.config/doublecmd/favoritetabs.xml
PollThread: Start polling
PollThread: AddPoll 13
Creating PixmapManager
Theme breeze not found
Loading icon theme dctheme
Creating PixmapManager done 32
TColumnsFileView.Create components
Creating TFileSystemFileSource
TColumnsFileView.Create components
FileSystemWatcher thread starting
PollThread: AddPoll 25
UDev: Begin monitoring
Detecting mounts through /proc/self/mounts
PollThread: AddPoll 26
frmMain.frmMainShow
qt.qpa.wayland: Wayland does not support QWindow::requestActivate()
qt.qpa.wayland: Wayland does not support QWindow::requestActivate()
qt.qpa.wayland: Wayland does not support QWindow::requestActivate()
Cannot mix incompatible Qt library (5.15.16) with this library (5.15.17)
[1]    45071 IOT instruction (core dumped)  doublecmd
```

### Additional context

KDE Plasma 6

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.05 (Warbler), 25.05.804745.7284e2decc98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/f62y3gjs50592xc38f2j4d4irrq5n0i8-nixos-25.05/nixos`


### Notify maintainers

@r-ryantm 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420136
