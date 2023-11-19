From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minizincide: 2.5.5 -> 2.7.6
Date: Sun, 19 Nov 2023 09:20:43 +0000
Message-ID: <265073.c1817797551@nixpkgs.nixlore.dev>
In-Reply-To: <265073@nixpkgs.nixlore.dev>
References: <265073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265073#issuecomment-1817797551
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here’s the log from the build failure:

```
building '/nix/store/4d9s0aira9q38ss3vz7y921mwxyhc55f-minizinc-ide-2.7.6.drv'...
qmakePrePhase
qtPreHook
unpacking sources
unpacking source archive /nix/store/ji1ahj8s83y014gv7q9j0s378cfiz6zb-source
source root is source/MiniZincIDE
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
QMAKEPATH=/nix/store/fawjz5gzrjs6jb7vs7p0fhx65wrv6zwh-qtbase-5.15.11-dev:/nix/store/a627aiw1awwc8lzgmkqj7ffwghy3f2q0-qtwayland-5.15.11-dev:/nix/store/lbk8r8g5f90hqm7cpbj6p9bs8468rwyb-qtdeclarative-5.15.11-dev:/nix/store/shqyklq66zhmz40296nz2ymacanmjwf1-qtsvg-5.15.11-dev:/nix/store/wnxy0nppz9k1r61xqamg7mbph8609anr-qtwebengine-5.15.15-dev:/nix/store/a92dr2ngzgl7fm1rsvniwm6wwcqipqqq-qtlocation-5.15.11-dev:/nix/store/0w7k0692v1dx4sb90phh39jfhdjcx95h-qtmultimedia-5.15.11-dev:/nix/store/0w217m58w6hy88a2pad7v7h02719fpr9-qtwebchannel-5.15.11-dev:/nix/store/wzw1hm2ygkl24w3x6h5di50v21v4m2w6-qtwebkit-5.212.0-alpha4-dev:/nix/store/m87h6gaazg8vylw9n3vadv7am8ris92g-qtsensors-5.15.11-dev
qmake PREFIX=/nix/store/cs151vxqpgsgvyq24kad418g9lsmggmr-minizinc-ide-2.7.6 NIX_OUTPUT_OUT=/nix/store/cs151vxqpgsgvyq24kad418g9lsmggmr-minizinc-ide-2.7.6 NIX_OUTPUT_DEV=/nix/store/cs151vxqpgsgvyq24kad418g9lsmggmr-minizinc-ide-2.7.6 NIX_OUTPUT_BIN=/nix/store/cs151vxqpgsgvyq24kad418g9lsmggmr-minizinc-ide-2.7.6 NIX_OUTPUT_DOC=/nix/store/cs151vxqpgsgvyq24kad418g9lsmggmr-minizinc-ide-2.7.6/share/doc/qt-5.15.11 NIX_OUTPUT_QML=/nix/store/cs151vxqpgsgvyq24kad418g9lsmggmr-minizinc-ide-2.7.6/lib/qt-5.15.11/qml NIX_OUTPUT_PLUGIN=/nix/store/cs151vxqpgsgvyq24kad418g9lsmggmr-minizinc-ide-2.7.6/lib/qt-5.15.11/plugins CONFIG+=release CONFIG+=nostrip
Info: creating stash file /build/source/MiniZincIDE/.qmake.stash
Project ERROR: Unknown module(s) in QT: websockets
error: builder for '/nix/store/4d9s0aira9q38ss3vz7y921mwxyhc55f-minizinc-ide-2.7.6.drv' failed with exit code 3;
```
