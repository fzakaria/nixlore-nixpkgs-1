From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snarkvm: init at 1.2.1
Date: Sat, 01 Feb 2025 20:02:01 +0000
Message-ID: <378103.c2629091683@nixpkgs.nixlore.dev>
In-Reply-To: <378103@nixpkgs.nixlore.dev>
References: <378103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378103#issuecomment-2629091683
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
>   cargo:warning=  147 | #        define fdopen(fd,mode) NULL /* No fdopen() */
       >
       >   cargo:warning=      |                                 ^
       >
       >   cargo:warning=/nix/store/x25662zlrvzy1aavv8y5vrk40bj8c8hr-clang-wrapper-19.1.6/resource-root/include/__stddef_null.h:26:14: note: expanded from macro 'NULL'
       >
       >   cargo:warning=   26 | #define NULL ((void*)0)
       >
       >   cargo:warning=      |              ^
       >
       >   cargo:warning=1 warning and 3 errors generated.
       >
       >   exit status: 1
       >
       >   --- stderr
       >   src/smoke.c:1:10: fatal error: 'zlib.h' file not found
       >       1 | #include <zlib.h>
       >         |          ^~~~~~~~
       >   1 error generated.
       >
       >
       >   error occurred: Command env -u IPHONEOS_DEPLOYMENT_TARGET "/nix/store/x25662zlrvzy1aavv8y5vrk40bj8c8hr-clang-wrapper-19.1.6/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-arch" "arm64" "-I" "src/zlib" "-fvisibility=hidden" "-DSTDC" "-D_LARGEFILE64_SOURCE" "-D_POSIX_SOURCE" "-D_C99_SOURCE" "-o" "/private/tmp/nix-build-snarkvm-1.2.1.drv-0/source/target/aarch64-apple-darwin/release/build/libz-sys-47d9d930f3530e22/out/lib/src/zlib/zutil.o" "-c" "src/zlib/zutil.c" with args "cc" did not execute successfully (status code exit status: 1).
       >
       >
```
