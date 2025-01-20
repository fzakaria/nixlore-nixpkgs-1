From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lpac: init at 2.2.1
Date: Mon, 20 Jan 2025 23:19:08 +0000
Message-ID: <375370.c2603349696@nixpkgs.nixlore.dev>
In-Reply-To: <375370@nixpkgs.nixlore.dev>
References: <375370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375370#issuecomment-2603349696
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       last 25 log lines:
       > [ 33%] Building C object euicc/CMakeFiles/euicc.dir/interface.c.o
       > [ 35%] Building C object euicc/CMakeFiles/euicc.dir/sha256.c.o
       > [ 37%] Building C object euicc/CMakeFiles/euicc.dir/tostr.c.o
       > [ 40%] Linking C shared library libeuicc.dylib
       > ld: warning: ignoring file /nix/store/x25662zlrvzy1aavv8y5vrk40bj8c8hr-clang-wrapper-19.1.6/resource-root/lib/darwin/libclang_rt.osx.a, building for macOS-x86_64 but attempting to link with file built for Mac Catalyst-arm64
       > [ 40%] Built target euicc
       > [ 48%] Building C object driver/CMakeFiles/euicc-drivers.dir/apdu/pcsc.c.o
       > [ 48%] Building C object driver/CMakeFiles/euicc-drivers.dir/driver.c.o
       > [ 48%] Building C object driver/CMakeFiles/euicc-drivers.dir/http/curl.c.o
       > [ 48%] Building C object driver/CMakeFiles/euicc-drivers.dir/http/stdio.c.o
       > [ 51%] Building C object driver/CMakeFiles/euicc-drivers.dir/apdu/stdio.c.o
       > In file included from /tmp/nix-build-lpac-2.2.1.drv-0/source/driver/apdu/pcsc.c:12:
       > /nix/store/94mq060mc4p6knpwix5li0icpfsa07qq-pcsclite-2.3.0-dev/include/PCSC/winscard.h:41:10: error: 'pcsclite.h' file not found with <angled> include; use "quotes" instead
       >    41 | #include <pcsclite.h>
       >       |          ^
       > In file included from /tmp/nix-build-lpac-2.2.1.drv-0/source/driver/apdu/pcsc.c:12:
       > In file included from /nix/store/94mq060mc4p6knpwix5li0icpfsa07qq-pcsclite-2.3.0-dev/include/PCSC/winscard.h:41:
       > /nix/store/94mq060mc4p6knpwix5li0icpfsa07qq-pcsclite-2.3.0-dev/include/PCSC/pcsclite.h:45:10: error: 'wintypes.h' file not found with <angled> include; use "quotes" instead
       >    45 | #include <wintypes.h>
       >       |          ^
       > 2 errors generated.
       > make[2]: *** [driver/CMakeFiles/euicc-drivers.dir/build.make:121: driver/CMakeFiles/euicc-drivers.dir/apdu/pcsc.c.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:241: driver/CMakeFiles/euicc-drivers.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
```
