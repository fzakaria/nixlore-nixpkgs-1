From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: leo-editor does not run
Date: Sat, 24 Aug 2024 02:36:42 +0000
Message-ID: <334923.c2308003331@nixpkgs.nixlore.dev>
In-Reply-To: <334923@nixpkgs.nixlore.dev>
References: <334923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334923#issuecomment-2308003331
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kashw2
> if using flakes you can update nixpkgs to follow master or nixpkgs-unstable

Are you sure?
```
/etc/nixos > nix flake update nixpkgs
warning: Git tree '/etc/nixos' is dirty
warning: updating lock file '/etc/nixos/flake.lock':
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/8a3354191c0d7144db9756a74755672387b702ba' (2024-08-18)
  → 'github:NixOS/nixpkgs/c374d94f1536013ca8e92341b540eba4c22f9c62' (2024-08-21)
warning: Git tree '/etc/nixos' is dirty
/etc/nixos > doas nixos-rebuild test
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
stopping the following units: cpufreq.service
activating the configuration...
setting up /etc...
reloading user units for axolotl...
restarting sysinit-reactivation.target
reloading the following units: dbus.service
restarting the following units: home-manager-axolotl.service, polkit.service
starting the following units: cpufreq.service
/etc/nixos > leo
Error starting Leo!
Please verify you've installed the required dependencies:
https://leo-editor.github.io/leo-editor/installing.html
Please ask for help at https://groups.google.com/g/leo-editor

Traceback (most recent call last):
  File "/nix/store/2902wng4hilllppnkhl4vzq42anwsbn3-leo-editor-6.8.1/share/leo-editor/leo/core/runLeo.py", line 45, in <module>
    from leo.core import leoApp
  File "/nix/store/2902wng4hilllppnkhl4vzq42anwsbn3-leo-editor-6.8.1/share/leo-editor/leo/core/leoApp.py", line 21, in <module>
    from leo.core.leoQt import QCloseEvent
  File "/nix/store/2902wng4hilllppnkhl4vzq42anwsbn3-leo-editor-6.8.1/share/leo-editor/leo/core/leoQt.py", line 5, in <module>
    from PyQt6 import QtCore, QtGui, QtWidgets
ModuleNotFoundError: No module named 'PyQt6'
Exception: leo exited with 1
  [tty 7]:1:1-3: leo
```
Are you sure?
