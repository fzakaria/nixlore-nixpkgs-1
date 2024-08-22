From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: leo-editor does not run
Date: Thu, 22 Aug 2024 01:24:21 +0000
Message-ID: <334923.c2303394765@nixpkgs.nixlore.dev>
In-Reply-To: <334923@nixpkgs.nixlore.dev>
References: <334923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334923#issuecomment-2303394765
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leonardoce Not fixed:
```
~ > nix-shell -p leo-editor --run leo                                                                                                   
fetching path input 'path:/nix/store/d9gbq853jvbccrz5g3y0irbwgc57w137-source'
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
```
