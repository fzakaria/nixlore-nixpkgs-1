From: "DrTeagle" <DrTeagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: g15 Daemon
Date: Fri, 27 Dec 2024 20:53:45 +0000
Message-ID: <368642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368642
X-GitHub-Login: DrTeagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

go on nixos unstable

1. build g15Daemon 1.9.5.3

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/jnpzj6h3ar9v11qfldf6x57dlmqqkjlr-libg15render-1.2.tar.bz2
source root is libg15render-1.2
setting SOURCE_DATE_EPOCH to timestamp 1167689595 of file libg15render-1.2/Makefile.in
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./config/ltmain.sh
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/834p7n48fyv3jk91ndw7pvyf8zx85hyl-libg15render-1.2
checking for a BSD-compatible install... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/install -c
checking whether build environment is sane... yes
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking for gcc... gcc
checking for C compiler default output file name... a.out
checking whether the C compiler works... yes
checking whether we are cross compiling... no
checking for suffix of executables... 
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking for style of include used by make... GNU
checking dependency style of gcc... none
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking for a sed that does not truncate output... /nix/store/abm77lnrkrkb58z6xp1qwjcr1xgkcfwm-gnused-4.9/bin/sed
checking for grep that handles long lines and -e... /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep -E
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for ld option to reload object files... -r
checking for BSD-compatible nm... nm
checking whether ln -s works... yes
checking how to recognise dependent libraries... (cached) pass_all
./configure: line 4397: /usr/bin/file: No such file or directory
checking how to run the C preprocessor... gcc -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking dlfcn.h usability... yes
checking dlfcn.h presence... yes
checking for dlfcn.h... yes
checking whether we are using the GNU C++ compiler... yes
checking whether g++ accepts -g... yes
checking dependency style of g++... none
checking how to run the C++ preprocessor... g++ -E
checking for g77... no
checking for f77... no
checking for xlf... no
checking for frt... no
checking for pgf77... no
checking for cf77... no
checking for fort77... no
checking for fl32... no
checking for af77... no
checking for f90... no
checking for xlf90... no
checking for pgf90... no
checking for pghpf... no
checking for epcf90... no
checking for gfortran... no
checking for g95... no
checking for f95... no
checking for fort... no
checking for xlf95... no
checking for ifort... no
checking for ifc... no
checking for efc... no
checking for pgf95... no
checking for lf95... no
checking for ftn... no
checking whether we are using the GNU Fortran 77 compiler... no
checking whether  accepts -g... no
checking the maximum length of command line arguments... 32768
checking command to parse nm output from gcc object... ok
checking for objdir... .libs
checking for ar... ar
checking for ranlib... ranlib
checking for strip... strip
checking for correct ltmain.sh version... yes
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC
checking if gcc PIC flag -fPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking whether the gcc linker (ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
configure: creating libtool
appending configuration tag "CXX" to libtool
checking for ld used by g++... ld
checking if the linker (ld) is GNU ld... yes
checking whether the g++ linker (ld) supports shared libraries... yes
checking for g++ option to produce PIC... -fPIC
checking if g++ PIC flag -fPIC works... yes
checking if g++ static flag -static works... no
checking if g++ supports -c -o file.o... yes
checking whether the g++ linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
appending configuration tag "F77" to libtool
checking whether to enable FreeType2 support... no
checking for writePixmapToLCD in -lg15... yes
checking for ceil in -lm... yes
checking for an ANSI C-conforming const... yes
checking for ANSI C header files... (cached) yes
checking for string.h... (cached) yes
checking ft2build.h usability... no
checking ft2build.h presence... no
checking for ft2build.h... no
checking for ANSI C header files... (cached) yes
checking for memset... yes
configure: creating ./config.status
config.status: creating Makefile
config.status: creating config.h
config.status: executing depfiles commands
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12 SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
make  all-am
make[1]: Entering directory '/build/libg15render-1.2'
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ./libtool --tag=CC --mode=compile gcc -DHAVE_CONFIG_H -I. -I. -I.    -g -O2  -g -O2 -c -o text.lo text.c
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ./libtool --tag=CC --mode=compile gcc -DHAVE_CONFIG_H -I. -I. -I.    -g -O2  -g -O2 -c -o pixel.lo pixel.c
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ./libtool --tag=CC --mode=compile gcc -DHAVE_CONFIG_H -I. -I. -I.    -g -O2  -g -O2 -c -o screen.lo screen.c
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ./libtool --tag=CC --mode=compile gcc -DHAVE_CONFIG_H -I. -I. -I.    -g -O2  -g -O2 -c -o font_6x4.lo font_6x4.c
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ./libtool --tag=CC --mode=compile gcc -DHAVE_CONFIG_H -I. -I. -I.    -g -O2  -g -O2 -c -o font_7x5.lo font_7x5.c
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ./libtool --tag=CC --mode=compile gcc -DHAVE_CONFIG_H -I. -I. -I.    -g -O2  -g -O2 -c -o font_8x8.lo font_8x8.c
mkdir .libs
 gcc -DHAVE_CONFIG_H -I. -I. -I. -g -O2 -g -O2 -c text.c  -fPIC -DPIC -o .libs/text.o
 gcc -DHAVE_CONFIG_H -I. -I. -I. -g -O2 -g -O2 -c pixel.c  -fPIC -DPIC -o .libs/pixel.o
 gcc -DHAVE_CONFIG_H -I. -I. -I. -g -O2 -g -O2 -c font_6x4.c  -fPIC -DPIC -o .libs/font_6x4.o
 gcc -DHAVE_CONFIG_H -I. -I. -I. -g -O2 -g -O2 -c font_8x8.c  -fPIC -DPIC -o .libs/font_8x8.o
 gcc -DHAVE_CONFIG_H -I. -I. -I. -g -O2 -g -O2 -c font_7x5.c  -fPIC -DPIC -o .libs/font_7x5.o
 gcc -DHAVE_CONFIG_H -I. -I. -I. -g -O2 -g -O2 -c screen.c  -fPIC -DPIC -o .libs/screen.o
[01m[Ktext.c:[m[K In function '[01m[Kg15r_renderString[m[K':
[01m[Ktext.c:109:24:[m[K [01;35m[Kwarning: [m[Kcomparison between pointer and integer
  109 |   for (i; stringOut[i] [01;35m[K!=[m[K NULL; ++i)
      |                        [01;35m[K^~[m[K
[01m[Kpixel.c:[m[K In function '[01m[Kg15r_drawLine[m[K':
[01m[Kpixel.c:109:7:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Kabs[m[K' [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration]8;;[m[K]
  109 |   if ([01;31m[Kabs[m[K (py2 - py1) > abs (px2 - px1))
      |       [01;31m[K^~~[m[K
[01m[Kpixel.c:21:1:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<stdlib.h>[m[K' or provide a declaration of '[01m[Kabs[m[K'
   20 | #include "libg15render.h"
  +++ |+[32m[K#include <stdlib.h>[m[K
   21 | 
[01m[Kpixel.c:[m[K In function '[01m[Kg15r_drawBar[m[K':
[01m[Kpixel.c:377:40:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Kceil[m[K' [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration]8;;[m[K]
  377 |   g15r_pixelBox (canvas, x1, y1, (int) [01;31m[Kceil[m[K (x1 + length), y2, color, 1, 1);
      |                                        [01;31m[K^~~~[m[K
[01m[Kpixel.c:21:1:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<math.h>[m[K' or provide a declaration of '[01m[Kceil[m[K'
   20 | #include "libg15render.h"
  +++ |+[32m[K#include <math.h>[m[K
   21 | 
[01m[Kpixel.c:377:40:[m[K [01;35m[Kwarning: [m[Kincompatible implicit declaration of built-in function '[01m[Kceil[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wbuiltin-declaration-mismatch-Wbuiltin-declaration-mismatch]8;;[m[K]
  377 |   g15r_pixelBox (canvas, x1, y1, (int) [01;35m[Kceil[m[K (x1 + length), y2, color, 1, 1);
      |                                        [01;35m[K^~~~[m[K
[01m[Kpixel.c:377:40:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<math.h>[m[K' or provide a declaration of '[01m[Kceil[m[K'
[01m[Kpixel.c:[m[K In function '[01m[Kg15r_loadWbmpToBuf[m[K':
[01m[Kpixel.c:485:12:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Kread[m[K' [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration]8;;[m[K]
  485 |     retval=[01;31m[Kread[m[K(wbmp_fd,headerbytes,5);
      |            [01;31m[K^~~~[m[K
[01m[Kpixel.c:503:23:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Kmalloc[m[K' [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration]8;;[m[K]
  503 |         buf = (char *)[01;31m[Kmalloc[m[K (buflen);
      |                       [01;31m[K^~~~~~[m[K
[01m[Kpixel.c:503:23:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<stdlib.h>[m[K' or provide a declaration of '[01m[Kmalloc[m[K'
[01m[Kpixel.c:503:23:[m[K [01;35m[Kwarning: [m[Kincompatible implicit declaration of built-in function '[01m[Kmalloc[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wbuiltin-declaration-mismatch-Wbuiltin-declaration-mismatch]8;;[m[K]
[01m[Kpixel.c:503:23:[m[K [01;36m[Knote: [m[Kinclude '[01m[K<stdlib.h>[m[K' or provide a declaration of '[01m[Kmalloc[m[K'
[01m[Kpixel.c:512:9:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Kclose[m[K' [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration]8;;[m[K]
  512 |         [01;31m[Kclose[m[K(wbmp_fd);
      |         [01;31m[K^~~~~[m[K
make[1]: *** [Makefile:333: pixel.lo] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: Leaving directory '/build/libg15render-1.2'
make: *** [Makefile:217: all] Error 2

```
## Additional context

## Metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

## Notify maintainers

@infinisil
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368642
