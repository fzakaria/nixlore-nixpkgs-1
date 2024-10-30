From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libAppleWM: 1.4.1 -> 1.4.1-unstable-2021-01-04
Date: Wed, 30 Oct 2024 19:19:33 +0000
Message-ID: <351776.c2448152965@nixpkgs.nixlore.dev>
In-Reply-To: <351776@nixpkgs.nixlore.dev>
References: <351776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351776#issuecomment-2448152965
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

log of error when adding `-v` to compile flag
```
clang version 16.0.6
Target: x86_64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/mww4g24fr7dasr4db0qjhi3l5kh25wzn-clang-16.0.6/bin
 (in-process)
 "/nix/store/mww4g24fr7dasr4db0qjhi3l5kh25wzn-clang-16.0.6/bin/clang-16" -cc1 -triple x86_64-apple-macosx11.3.0 -Wundef-prefix=TARGET_OS_ -Werror=undef-prefix -Wdeprecated-objc-isa-usage -Werror=deprecated-objc-isa-usage -emit-obj -disable-free -clear-ast-before-backend -disable-llvm-verifier -discard-value-names -main-file-name applewm.c -mrelocation-model pic -pic-level 2 -mframe-pointer=all -relaxed-aliasing -ffp-contract=on -fno-rounding-math -funwind-tables=2 -target-sdk-version=11.3 -fcompatibility-qualified-id-block-type-checking -fvisibility-inlines-hidden-static-local-var -target-cpu penryn -tune-cpu generic -mllvm -treat-scalable-fixed-error-as-warning -debug-info-kind=standalone -dwarf-version=4 -debugger-tuning=lldb -target-linker-version 951.9 -v -fcoverage-compilation-dir=/Users/anna/tmp/xorg/libAppleWM-1.4.1/src -resource-dir /nix/store/9d4xm06iy9lf0xc8g1fmpsmcj6sarmw8-clang-wrapper-16.0.6/resource-root -dependency-file .deps/applewm.Tpo -MT applewm.lo -sys-header-deps -MP -idirafter /nix/store/sj7d5nmfgchx43r1rccg0my49maazcr2-libSystem-B/include -isystem /nix/store/mi5qlpysa4m739p7q2cq3nxbibxh4vgn-libcxx-16.0.6-dev/include -isystem /nix/store/hn854dgwhphsfv0zyavnmijmh2d5vk2v-compiler-rt-libc-16.0.6-dev/include -isystem /nix/store/2a269kwrklbcdlfil8mkgi3f9c9b67jr-xorgproto-2024.1/include -isystem /nix/store/pkijmdb5jnla9j7sszjr4wv574grmahb-libX11-1.8.10-dev/include -isystem /nix/store/2a269kwrklbcdlfil8mkgi3f9c9b67jr-xorgproto-2024.1/include -isystem /nix/store/8m3kphp4065051gpywaaivqg1i0mcwv6-libxcb-1.17.0-dev/include -isystem /nix/store/gs0c5fwx0d5vxwyrrdr2zb415j8ni0w4-libXext-1.3.6-dev/include -isystem /nix/store/1hrpf5zj0gs8684lxlvx4w9v542fkcg0-libXau-1.0.11-dev/include -isystem /nix/store/adzg5y6cyvxbx9wnnlf887l2qyqdbw7w-libiconv-107-dev/include -isystem /nix/store/jnsh7dlrzm8hajpic8374v97kjmrdavw-libresolv-83-dev/include -isystem /nix/store/ik99d6pm73vr8pjc058ch059cwh3bqrq-libsbuf-14.1.0-dev/include -isystem /nix/store/j6q1z4sr909lc33y9kdh5d0b31dgyrn6-cups-headers-2.4.11/include -isysroot /nix/store/22flqwpyxjdkfqkbmagi069w2h7vmxnv-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -U _FORTIFY_SOURCE -D HAVE_CONFIG_H -I . -I .. -I /nix/store/2a269kwrklbcdlfil8mkgi3f9c9b67jr-xorgproto-2024.1/include -I /nix/store/pkijmdb5jnla9j7sszjr4wv574grmahb-libX11-1.8.10-dev/include -I /nix/store/gs0c5fwx0d5vxwyrrdr2zb415j8ni0w4-libXext-1.3.6-dev/include -F/System/Library/Frameworks/ApplicationServices.framework/Frameworks -I ../include -I ../include/X11 -I ../include/X11/extensions -D PIC -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=2 -internal-isystem /nix/store/22flqwpyxjdkfqkbmagi069w2h7vmxnv-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/local/include -internal-isystem /nix/store/9d4xm06iy9lf0xc8g1fmpsmcj6sarmw8-clang-wrapper-16.0.6/resource-root/include -internal-externc-isystem /nix/store/22flqwpyxjdkfqkbmagi069w2h7vmxnv-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include -source-date-epoch 1302130966 -O2 -Wformat -Wformat-security -Werror=format-security -Wall -Wpointer-arith -Wstrict-prototypes -Wmissing-prototypes -Wmissing-declarations -Wnested-externs -Wbad-function-cast -Wformat=2 -fdebug-compilation-dir=/Users/anna/tmp/xorg/libAppleWM-1.4.1/src -ferror-limit 19 -fzero-call-used-regs=used-gpr -fwrapv -stack-protector 2 -stack-protector-buffer-size 4 -fblocks -fencode-extended-block-signature -fregister-global-dtors-with-atexit -fgnuc-version=4.2.1 -fmax-type-align=16 -vectorize-loops -vectorize-slp -D__GCC_HAVE_DWARF2_CFI_ASM=1 -o .libs/applewm.o -x c applewm.c
clang -cc1 version 16.0.6 based upon LLVM 16.0.6 default target x86_64-apple-darwin20.6.0
ignoring nonexistent directory "/nix/store/22flqwpyxjdkfqkbmagi069w2h7vmxnv-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/local/include"
ignoring nonexistent directory "/nix/store/22flqwpyxjdkfqkbmagi069w2h7vmxnv-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/Library/Frameworks"
ignoring duplicate directory "/nix/store/2a269kwrklbcdlfil8mkgi3f9c9b67jr-xorgproto-2024.1/include"
  as it is a non-system directory that duplicates a system directory
ignoring duplicate directory "/nix/store/pkijmdb5jnla9j7sszjr4wv574grmahb-libX11-1.8.10-dev/include"
  as it is a non-system directory that duplicates a system directory
ignoring duplicate directory "/nix/store/2a269kwrklbcdlfil8mkgi3f9c9b67jr-xorgproto-2024.1/include"
ignoring duplicate directory "/nix/store/gs0c5fwx0d5vxwyrrdr2zb415j8ni0w4-libXext-1.3.6-dev/include"
  as it is a non-system directory that duplicates a system directory
#include "..." search starts here:
#include <...> search starts here:
 .
 ..
 /System/Library/Frameworks/ApplicationServices.framework/Frameworks (framework directory)
 ../include
 ../include/X11
 ../include/X11/extensions
 /nix/store/mi5qlpysa4m739p7q2cq3nxbibxh4vgn-libcxx-16.0.6-dev/include
 /nix/store/hn854dgwhphsfv0zyavnmijmh2d5vk2v-compiler-rt-libc-16.0.6-dev/include
 /nix/store/2a269kwrklbcdlfil8mkgi3f9c9b67jr-xorgproto-2024.1/include
 /nix/store/pkijmdb5jnla9j7sszjr4wv574grmahb-libX11-1.8.10-dev/include
 /nix/store/8m3kphp4065051gpywaaivqg1i0mcwv6-libxcb-1.17.0-dev/include
 /nix/store/gs0c5fwx0d5vxwyrrdr2zb415j8ni0w4-libXext-1.3.6-dev/include
 /nix/store/1hrpf5zj0gs8684lxlvx4w9v542fkcg0-libXau-1.0.11-dev/include
 /nix/store/adzg5y6cyvxbx9wnnlf887l2qyqdbw7w-libiconv-107-dev/include
 /nix/store/jnsh7dlrzm8hajpic8374v97kjmrdavw-libresolv-83-dev/include
 /nix/store/ik99d6pm73vr8pjc058ch059cwh3bqrq-libsbuf-14.1.0-dev/include
 /nix/store/j6q1z4sr909lc33y9kdh5d0b31dgyrn6-cups-headers-2.4.11/include
 /nix/store/9d4xm06iy9lf0xc8g1fmpsmcj6sarmw8-clang-wrapper-16.0.6/resource-root/include
 /nix/store/22flqwpyxjdkfqkbmagi069w2h7vmxnv-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include
 /nix/store/22flqwpyxjdkfqkbmagi069w2h7vmxnv-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks (framework directory)
 /nix/store/sj7d5nmfgchx43r1rccg0my49maazcr2-libSystem-B/include
End of search list.
applewm.c:43:10: fatal error: 'HIServices/Processes.h' file not found
#include <HIServices/Processes.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~
applewm.c:43:10: note: did not find header 'Processes.h' in framework 'HIServices' (loaded from '/System/Library/Frameworks/ApplicationServices.framework/Frameworks')
```
