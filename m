From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] _86Box: darwin support, add maintainer, derivation cleanup (`with lib;` and RFC format)
Date: Sat, 17 Aug 2024 15:18:36 +0000
Message-ID: <335384.c2294888616@nixpkgs.nixlore.dev>
In-Reply-To: <335384@nixpkgs.nixlore.dev>
References: <335384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335384#issuecomment-2294888616
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 335384` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- _86Box
- _86Box-with-roms

Log:
```console
# ...
[ 94%] Building CXX object src/qt/CMakeFiles/ui.dir/ui_autogen/VNU7RW3YIC/qrc_qt_resources.cpp.o
[ 95%] Building CXX object src/qt/CMakeFiles/ui.dir/ui_autogen/EJRQKI7XPS/qrc_qt_translations.cpp.o
In file included from /tmp/nix-build-86Box-4.1.1.drv-1/source/src/qt/macos_event_filter.mm:4:
In file included from /nix/store/w318jrlg717m0kfksb54ckmvch8iv2xs-apple-framework-AppKit-11.0.0/Library/Frameworks/AppKit.framework/Headers/AppKit.h:10:
In file included from /nix/store/nj1gfq14smax91lsdr2p45awbvp1bzlm-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/Foundation.h:87:
In file included from /nix/store/nj1gfq14smax91lsdr2p45awbvp1bzlm-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSURLCredential.h:9:
In file included from /nix/store/1kfd4fm8bnpz921xiwwd33ygs55xpff4-apple-framework-Security-11.0.0/Library/Frameworks/Security.framework/Headers/Security.h:87:
/nix/store/1kfd4fm8bnpz921xiwwd33ygs55xpff4-apple-framework-Security-11.0.0/Library/Frameworks/Security.framework/Headers/SecCode.h:35:10: fatal error: 'xpc/xpc.h' file not found
#include <xpc/xpc.h>
         ^~~~~~~~~~~
1 error generated.
make[2]: *** [src/qt/CMakeFiles/ui.dir/build.make:871: src/qt/CMakeFiles/ui.dir/macos_event_filter.mm.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1252: src/qt/CMakeFiles/ui.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```
