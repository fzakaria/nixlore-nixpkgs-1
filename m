From: "pelikanade" <pelikanade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlitestudio: include official plugins
Date: Tue, 17 Jun 2025 01:56:36 +0000
Message-ID: <413765.c2978677162@nixpkgs.nixlore.dev>
In-Reply-To: <413765@nixpkgs.nixlore.dev>
References: <413765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413765#issuecomment-2978677162
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
g++ -c -pipe -Wno-cast-function-type -O2 -std=gnu++1z -Wall -Wextra -D_REENTRANT -fPIC -DPROJECT_MODULE_NAME=ScriptingPython -DSCRIPTINGPYTHON_LIBRARY -DQT_NO_DEBUG -DQT_PLUGIN -DQT_CORE_LIB -I../Plugins/ScriptingPython -I. -I/nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10/include/python3.12 -I../SQLiteStudio3/coreSQLiteStudio -I../SQLiteStudio3/coreSQLiteStudio -I../Plugins -I/nix/store/3xhnggk8yb6rra0a1j0gmj5c4j9yl949-qtbase-5.15.16-dev/include/QtCore -I../output/build -I/nix/store/3xhnggk8yb6rra0a1j0gmj5c4j9yl949-qtbase-5.15.16-dev/mkspecs/linux-g++ -o ../output/build/qrc_qmake_qmake_qm_files.o qrc_qmake_qmake_qm_files.cpp
/nix/store/ammn9r8dxwx0rdssbl6y9mlgrx4g2808-binutils-2.44/bin/ld: .eh_frame_hdr refers to overlapping FDEs
/nix/store/ammn9r8dxwx0rdssbl6y9mlgrx4g2808-binutils-2.44/bin/ld: final link failed: bad value
```
