From: "towry" <towry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: 0.12.0 -> 0.12.1
Date: Mon, 10 Jun 2024 16:46:32 +0000
Message-ID: <317896.c2158853034@nixpkgs.nixlore.dev>
In-Reply-To: <317896@nixpkgs.nixlore.dev>
References: <317896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317896#issuecomment-2158853034
X-GitHub-Login: towry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
1 error generated.
make[2]: *** [CMakeFiles/zigcpp.dir/build.make:76: CMakeFiles/zigcpp.dir/src/zig_llvm.cpp.o] Error 1
make[2]: *** [CMakeFiles/zigcpp.dir/build.make:118: CMakeFiles/zigcpp.dir/src/zig_clang_driver.cpp.o] Error 1
1 error generated.
make[2]: *** [CMakeFiles/zigcpp.dir/build.make:104: CMakeFiles/zigcpp.dir/src/zig_clang.cpp.o] Error 1
1 error generated.
make[2]: *** [CMakeFiles/zigcpp.dir/build.make:132: CMakeFiles/zigcpp.dir/src/zig_clang_cc1_main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:91: CMakeFiles/zigcpp.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/nlhd0cx7s7xfzp8nh7944gj9kdgxc7hp-zig-0.12.0.drv' failed with exit code 2;
       last 25 log lines:
       > In file included from /nix/store/y8syj9kfc1ilxypqg2cqr5y6ziqv9pnk-clang-17.0.6-dev/include/clang/Driver/Driver.h:12:
       > In file included from /nix/store/y8syj9kfc1ilxypqg2cqr5y6ziqv9pnk-clang-17.0.6-dev/include/clang/Basic/Diagnostic.h:17:
       > In file included from /nix/store/y8syj9kfc1ilxypqg2cqr5y6ziqv9pnk-clang-17.0.6-dev/include/clang/Basic/DiagnosticIDs.h:17:
       > In file included from /nix/store/y8syj9kfc1ilxypqg2cqr5y6ziqv9pnk-clang-17.0.6-dev/include/clang/Basic/LLVM.h:21:
       > In file included from /nix/store/dpv02p7qq4x7l3fpskh1abfqc7401rg6-llvm-17.0.6-dev/include/llvm/Support/Casting.h:17:
       > /nix/store/dpv02p7qq4x7l3fpskh1abfqc7401rg6-llvm-17.0.6-dev/include/llvm/Support/Compiler.h:20:10: fatal error: 'stddef.h' file not found
       >    20 | #include <stddef.h>
       >       |          ^~~~~~~~~~
       > make[1]: *** [CMakeFiles/Makefile2:117: CMakeFiles/zig-wasm2c.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > 1 error generated.
       > make[2]: *** [CMakeFiles/zigcpp.dir/build.make:90: CMakeFiles/zigcpp.dir/src/zig_llvm-ar.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > 1 error generated.
       > make[2]: *** [CMakeFiles/zigcpp.dir/build.make:146: CMakeFiles/zigcpp.dir/src/zig_clang_cc1as_main.cpp.o] Error 1
       > 1 error generated.
       > 1 error generated.
       > make[2]: *** [CMakeFiles/zigcpp.dir/build.make:76: CMakeFiles/zigcpp.dir/src/zig_llvm.cpp.o] Error 1
       > make[2]: *** [CMakeFiles/zigcpp.dir/build.make:118: CMakeFiles/zigcpp.dir/src/zig_clang_driver.cpp.o] Error 1
       > 1 error generated.
       > make[2]: *** [CMakeFiles/zigcpp.dir/build.make:104: CMakeFiles/zigcpp.dir/src/zig_clang.cpp.o] Error 1
       > 1 error generated.
       > make[2]: *** [CMakeFiles/zigcpp.dir/build.make:132: CMakeFiles/zigcpp.dir/src/zig_clang_cc1_main.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:91: CMakeFiles/zigcpp.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix-store -l /nix/store/nlhd0cx7s7xfzp8nh7944gj9kdgxc7hp-zig-0.12.0.drv'.
```
