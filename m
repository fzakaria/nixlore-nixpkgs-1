From: "jzbor" <jzbor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: polyml
Date: Tue, 07 Jan 2025 21:39:05 +0000
Message-ID: <371924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371924
X-GitHub-Login: jzbor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *polyml* from `nixpkgs/nixos-unstable`

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/0dycagrc7p6rwbisz6nmr584b78y6hdh-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1 --enable-shared --with-system-libffi --with-gmp
configure: WARNING: unrecognized options: --with-system-libffi
checking for a BSD-compatible install... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking whether make supports the include directive... yes (GNU style)
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking whether gcc understands -c and -o together... yes
checking dependency style of gcc... none
checking for gcc options needed to detect all undeclared functions... none needed
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for sys/select.h... yes
checking for sys/socket.h... yes
checking whether _WIN32 is declared... no
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/abm77lnrkrkb58z6xp1qwjcr1xgkcfwm-gnused-4.9/bin/sed
checking for grep that handles long lines and -e... /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep -E
checking for fgrep... /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep -F
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-pc-linux-gnu file names to x86_64-pc-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-pc-linux-gnu file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
checking command to parse nm output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/dd
checking how to truncate binary pipes... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/dd bs=4096 count=1
checking for mt... no
checking if : is a manifest tool... no
checking for dlfcn.h... yes
checking for objdir... .libs
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (ld -m elf_x86_64) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking whether to enable maintainer-specific portions of Makefiles... no
checking whether the compiler supports GNU C++... yes
checking whether g++ accepts -g... yes
checking for g++ option to enable C++11 features... none needed
checking dependency style of g++... none
checking how to run the C++ preprocessor... g++ -E
checking for ld used by g++... ld -m elf_x86_64
checking if the linker (ld -m elf_x86_64) is GNU ld... yes
checking whether the g++ linker (ld -m elf_x86_64) supports shared libraries... yes
checking for g++ option to produce PIC... -fPIC -DPIC
checking if g++ PIC flag -fPIC -DPIC works... yes
checking if g++ static flag -static works... no
checking if g++ supports -c -o file.o... yes
checking if g++ supports -c -o file.o... (cached) yes
checking whether the g++ linker (ld -m elf_x86_64) supports shared libraries... yes
checking dynamic linker characteristics... (cached) GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking for gcc... (cached) gcc
checking whether the compiler supports GNU C... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for gcc option to enable C11 features... (cached) none needed
checking whether gcc understands -c and -o together... (cached) yes
checking dependency style of gcc... (cached) none
checking whether make sets $(MAKE)... (cached) yes
checking how to run the C preprocessor... gcc -E
checking dependency style of gcc... none
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... no
checking for main in -lstdc++... yes
checking for library containing dlopen... none required
checking for library containing floor... -lm
checking for _ prefix in compiled symbols... no
checking for size_t... yes
checking for working alloca.h... yes
checking for alloca... yes
checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking for sys/wait.h that is POSIX.1 compatible... yes
checking for stdio.h... (cached) yes
checking for time.h... yes
checking for fcntl.h... yes
checking for float.h... yes
checking for limits.h... yes
checking for locale.h... yes
checking for malloc.h... yes
checking for netdb.h... yes
checking for netinet/in.h... yes
checking for stddef.h... yes
checking for stdlib.h... (cached) yes
checking for string.h... (cached) yes
checking for sys/file.h... yes
checking for sys/ioctl.h... yes
checking for sys/param.h... yes
checking for sys/socket.h... (cached) yes
checking for sys/systeminfo.h... no
checking for sys/time.h... yes
checking for unistd.h... (cached) yes
checking for values.h... yes
checking for dlfcn.h... (cached) yes
checking for signal.h... yes
checking for ucontext.h... yes
checking for assert.h... yes
checking for ctype.h... yes
checking for direct.h... no
checking for errno.h... yes
checking for excpt.h... no
checking for fenv.h... yes
checking for fpu_control.h... yes
checking for grp.h... yes
checking for ieeefp.h... no
checking for io.h... no
checking for math.h... yes
checking for memory.h... yes
checking for netinet/tcp.h... yes
checking for arpa/inet.h... yes
checking for poll.h... yes
checking for pwd.h... yes
checking for siginfo.h... no
checking for stdarg.h... yes
checking for sys/errno.h... yes
checking for sys/filio.h... no
checking for sys/mman.h... yes
checking for sys/resource.h... yes
checking for sys/sockio.h... no
checking for sys/stat.h... (cached) yes
checking for termios.h... yes
checking for sys/times.h... yes
checking for sys/types.h... (cached) yes
checking for sys/uio.h... yes
checking for sys/un.h... yes
checking for sys/utsname.h... yes
checking for sys/select.h... (cached) yes
checking for sys/sysctl.h... no
checking for sys/elf_SPARC.h... no
checking for sys/elf_386.h... no
checking for sys/elf_amd64.h... no
checking for asm/elf.h... yes
checking for machine/reloc.h... no
checking for i386/elf_machdep.h... no
checking for mach-o/x86_64/reloc.h... no
checking for mach-o/arm64/reloc.h... no
checking for windows.h... no
checking for tchar.h... no
checking for semaphore.h... yes
checking for stdint.h... (cached) yes
checking for inttypes.h... (cached) yes
checking for pkg-config... no
checking for __gmpn_tdiv_qr in -lgmp... yes
checking for gmp.h... yes
checking for library containing pthread_create... none required
checking for pthread.h... yes
checking for library containing gethostbyname... none required
checking for library containing getsockopt... none required
checking for library containing sem_wait... none required
checking for X... no
checking for IMAGE_FILE_HEADER... no
checking for elf.h... yes
checking for _Bool... yes
checking for stdbool.h that conforms to C99... yes
checking for an ANSI C-conforming const... yes
checking for int16_t... yes
checking for uint16_t... yes
checking for int32_t... yes
checking for uint32_t... yes
checking for int64_t... yes
checking for uint64_t... yes
checking for intptr_t... yes
checking for uintptr_t... yes
checking for uid_t in sys/types.h... yes
checking for mode_t... yes
checking for off_t... yes
checking for pid_t... yes
checking for size_t... (cached) yes
checking for ssize_t... yes
checking whether struct tm is in sys/time.h or time.h... time.h
checking for struct stat.st_atim... yes
checking for struct stat.st_atimespec... no
checking for struct stat.st_atimensec... no
checking for struct stat.st_atime_n... no
checking for struct stat.st_uatime... no
checking for ucontext_t... yes
checking for struct sigcontext... yes
checking for stack_t... yes
checking for sighandler_t... no
checking for sig_t... yes
checking for socklen_t... yes
checking for SYSTEM_LOGICAL_PROCESSOR_INFORMATION... no
checking for long long... yes
checking for ssize_t... (cached) yes
checking for ptrdiff_t... yes
checking size of void*... 8
checking size of long... 8
checking size of int... 4
checking size of long long... 8
checking size of double... 8
checking size of float... 4
checking whether byte ordering is bigendian... no
checking for error_at_line... yes
checking type of array argument to getgroups... gid_t
checking for getgroups... yes
checking for working getgroups... yes
checking whether getpgrp requires zero arguments... yes
checking whether gcc needs -traditional... no
checking types of arguments for select... int,fd_set *,struct timeval *
checking whether lstat correctly handles trailing slash... yes
checking whether stat accepts an empty string... no
checking for working strtod... yes
checking for dlopen... yes
checking for strtod... (cached) yes
checking for dtoa... no
checking for getpagesize... yes
checking for sigaltstack... yes
checking for mmap... yes
checking for mkstemp... yes
checking whether fpsetmask is declared... no
checking for sysctl... no
checking for sysctlbyname... no
checking for localtime_r... yes
checking for gmtime_r... yes
checking for ctermid... yes
checking for tcdrain... yes
checking for _ftelli64... no
checking for pthread_jit_write_protect_np... no
checking for mcontext_t.gregs... yes
checking for mcontext_t.regs... no
checking for mcontext_t.mc_esp... no
checking for struct mcontext.ss... no
checking for struct __darwin_mcontext.ss... no
checking for struct __darwin_mcontext.__ss... no
checking for struct __darwin_mcontext32.ss... no
checking for struct __darwin_mcontext32.__ss... no
checking for struct __darwin_mcontext64.ss... no
checking for struct __darwin_mcontext64.__ss... no
checking for struct sockaddr_un.sun_len... no
checking for git... no
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating libpolyml/Makefile
config.status: creating libpolyml/polyml.pc
config.status: creating libpolymain/Makefile
config.status: creating modules/Makefile
config.status: creating modules/IntInfAsInt/Makefile
config.status: creating polyc
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
config.status: executing basis commands
config.status: executing mlsource commands
configure: WARNING: unrecognized options: --with-system-libffi
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
make  all-recursive
make[1]: Entering directory '/build/source'
Making all in libpolyml
make[2]: Entering directory '/build/source/libpolyml'
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o arb.lo arb.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c arb.cpp  -fPIC -DPIC -o .libs/arb.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o bitmap.lo bitmap.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c bitmap.cpp  -fPIC -DPIC -o .libs/bitmap.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o bytecode.lo bytecode.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c bytecode.cpp  -fPIC -DPIC -o .libs/bytecode.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o check_objects.lo check_objects.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c check_objects.cpp  -fPIC -DPIC -o .libs/check_objects.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o diagnostics.lo diagnostics.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c diagnostics.cpp  -fPIC -DPIC -o .libs/diagnostics.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o errors.lo errors.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c errors.cpp  -fPIC -DPIC -o .libs/errors.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o exporter.lo exporter.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c exporter.cpp  -fPIC -DPIC -o .libs/exporter.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o gc.lo gc.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c gc.cpp  -fPIC -DPIC -o .libs/gc.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o gc_check_weak_ref.lo gc_check_weak_ref.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c gc_check_weak_ref.cpp  -fPIC -DPIC -o .libs/gc_check_weak_ref.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o gc_copy_phase.lo gc_copy_phase.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c gc_copy_phase.cpp  -fPIC -DPIC -o .libs/gc_copy_phase.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o gc_mark_phase.lo gc_mark_phase.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c gc_mark_phase.cpp  -fPIC -DPIC -o .libs/gc_mark_phase.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o gc_progress.lo gc_progress.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c gc_progress.cpp  -fPIC -DPIC -o .libs/gc_progress.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o gc_share_phase.lo gc_share_phase.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c gc_share_phase.cpp  -fPIC -DPIC -o .libs/gc_share_phase.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o gc_update_phase.lo gc_update_phase.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c gc_update_phase.cpp  -fPIC -DPIC -o .libs/gc_update_phase.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o gctaskfarm.lo gctaskfarm.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c gctaskfarm.cpp  -fPIC -DPIC -o .libs/gctaskfarm.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o heapsizing.lo heapsizing.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c heapsizing.cpp  -fPIC -DPIC -o .libs/heapsizing.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o locking.lo locking.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c locking.cpp  -fPIC -DPIC -o .libs/locking.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o memmgr.lo memmgr.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c memmgr.cpp  -fPIC -DPIC -o .libs/memmgr.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o mpoly.lo mpoly.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c mpoly.cpp  -fPIC -DPIC -o .libs/mpoly.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o network.lo network.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c network.cpp  -fPIC -DPIC -o .libs/network.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o objsize.lo objsize.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c objsize.cpp  -fPIC -DPIC -o .libs/objsize.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o pexport.lo pexport.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c pexport.cpp  -fPIC -DPIC -o .libs/pexport.o
[01m[Kpexport.cpp:[m[K In member function '[01m[Kbool PImport::[01;32m[KGetValue[m[K(PolyWord*)[m[K':
[01m[Kpexport.cpp:473:15:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  473 |         [01;35m[Kfscanf(f, "%" POLYUFMT, &obj)[m[K;
      |         [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:482:15:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  482 |         [01;35m[Kfscanf(f, "%" POLYSFMT, &j)[m[K;
      |         [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:[m[K In member function '[01m[Kbool PImport::[01;32m[KDoImport[m[K()[m[K':
[01m[Kpexport.cpp:519:11:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  519 |     [01;35m[Kfscanf(f, "%" POLYUFMT, &nObjects)[m[K;
      |     [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:534:11:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  534 |     [01;35m[Kfscanf(f, "%" POLYUFMT, &nRoot)[m[K;
      |     [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:543:15:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  543 |         [01;35m[Kfscanf(f, "%u", &wordLength)[m[K;
      |         [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:560:15:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  560 |         [01;35m[Kfscanf(f, "%" POLYUFMT, &objNo)[m[K;
      |         [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:579:19:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  579 |             [01;35m[Kfscanf(f, "%" POLYUFMT, &nWords)[m[K;
      |             [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:584:19:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  584 |             [01;35m[Kfscanf(f, "%" POLYUFMT, &nBytes)[m[K;
      |             [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:592:19:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  592 |             [01;35m[Kfscanf(f, "%" POLYUFMT, &nBytes)[m[K;
      |             [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:602:19:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  602 |             [01;35m[Kfscanf(f, "%" POLYUFMT ",%" POLYUFMT, &nWords, &nBytes)[m[K;
      |             [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:610:19:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  610 |             [01;35m[Kfscanf(f, "%" POLYUFMT, &nWords)[m[K; // This is the number of items.
      |             [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:616:19:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  616 |             [01;35m[Kfscanf(f, "%" POLYUFMT, &nWords)[m[K; // This was the number of words.
      |             [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:627:19:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  627 |             [01;35m[Kfscanf(f, "%" POLYUFMT, &nBytes)[m[K;
      |             [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:668:15:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  668 |         [01;35m[Kfscanf(f, "%" POLYUFMT, &objNo)[m[K;
      |         [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:691:19:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  691 |             [01;35m[Kfscanf(f, "%" POLYUFMT, &nWords)[m[K;
      |             [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:704:23:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  704 |                 [01;35m[Kfscanf(f, "%" POLYUFMT, &obj)[m[K;
      |                 [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:728:23:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  728 |                 [01;35m[Kfscanf(f, "%" POLYUFMT, &nBytes)[m[K;
      |                 [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:733:27:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  733 |                     [01;35m[Kfscanf(f, "%02x", &n)[m[K;
      |                     [01;35m[K~~~~~~^~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:752:23:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  752 |                 [01;35m[Kfscanf(f, "%" POLYUFMT, &nBytes)[m[K;
      |                 [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:758:27:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  758 |                     [01;35m[Kfscanf(f, "%02x", &n)[m[K;
      |                     [01;35m[K~~~~~~^~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:777:23:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  777 |                 [01;35m[Kfscanf(f, "%" POLYUFMT ",%" POLYUFMT, &nWords, &nBytes)[m[K;
      |                 [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:783:27:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  783 |                     [01;35m[Kfscanf(f, "%02x", &n)[m[K;
      |                     [01;35m[K~~~~~~^~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:812:31:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  812 |                         [01;35m[Kfscanf(f, "%" POLYUFMT ",%d", &offset, &code)[m[K;
      |                         [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:820:35:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  820 |                             [01;35m[Kfscanf(f, "%" POLYUFMT, &obj)[m[K;
      |                             [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpexport.cpp:855:23:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kint[01;32m[K fscanf[m[K(FILE*, const char*, ...)[m[K' declared with attribute '[01m[Kwarn_unused_result[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  855 |                 [01;35m[Kfscanf(f, "%" POLYUFMT, &nBytes)[m[K;
      |                 [01;35m[K~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o poly_specific.lo poly_specific.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c poly_specific.cpp  -fPIC -DPIC -o .libs/poly_specific.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o polyffi.lo polyffi.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c polyffi.cpp  -fPIC -DPIC -o .libs/polyffi.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o polystring.lo polystring.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c polystring.cpp  -fPIC -DPIC -o .libs/polystring.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o process_env.lo process_env.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c process_env.cpp  -fPIC -DPIC -o .libs/process_env.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o processes.lo processes.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c processes.cpp  -fPIC -DPIC -o .libs/processes.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o profiling.lo profiling.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c profiling.cpp  -fPIC -DPIC -o .libs/profiling.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o quick_gc.lo quick_gc.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c quick_gc.cpp  -fPIC -DPIC -o .libs/quick_gc.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o realconv.lo realconv.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c realconv.cpp  -fPIC -DPIC -o .libs/realconv.o
[01m[Krealconv.cpp:[m[K In function '[01m[KBigint*[01;32m[K Balloc[m[K(int)[m[K':
[01m[Krealconv.cpp:609:56:[m[K [01;35m[Kwarning: [m[Kcomparison of integer expressions of different signedness: '[01m[Klong int[m[K' and '[01m[Klong unsigned int[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare]8;;[m[K]
  609 |         if (k <= Kmax && pmem_next - private_mem + len [01;35m[K<[m[K= PRIVATE_mem) {
      |                                                        [01;35m[K^[m[K
[01m[Krealconv.cpp:[m[K In function '[01m[Kchar*[01;32m[K rv_alloc[m[K(int)[m[K':
[01m[Krealconv.cpp:3631:58:[m[K [01;35m[Kwarning: [m[Kcomparison of integer expressions of different signedness: '[01m[Klong unsigned int[m[K' and '[01m[Kint[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare]8;;[m[K]
 3631 |         [01;35m[Ksizeof(Bigint) - sizeof(ULong) - sizeof(int) + j <= i[m[K;
      |         [01;35m[K~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~[m[K
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o reals.lo reals.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c reals.cpp  -fPIC -DPIC -o .libs/reals.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o rts_module.lo rts_module.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c rts_module.cpp  -fPIC -DPIC -o .libs/rts_module.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o rtsentry.lo rtsentry.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c rtsentry.cpp  -fPIC -DPIC -o .libs/rtsentry.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o run_time.lo run_time.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c run_time.cpp  -fPIC -DPIC -o .libs/run_time.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o save_vec.lo save_vec.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c save_vec.cpp  -fPIC -DPIC -o .libs/save_vec.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o savestate.lo savestate.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c savestate.cpp  -fPIC -DPIC -o .libs/savestate.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o scanaddrs.lo scanaddrs.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c scanaddrs.cpp  -fPIC -DPIC -o .libs/scanaddrs.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o sharedata.lo sharedata.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c sharedata.cpp  -fPIC -DPIC -o .libs/sharedata.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o sighandler.lo sighandler.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c sighandler.cpp  -fPIC -DPIC -o .libs/sighandler.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o statistics.lo statistics.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c statistics.cpp  -fPIC -DPIC -o .libs/statistics.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o timing.lo timing.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c timing.cpp  -fPIC -DPIC -o .libs/timing.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o xwindows.lo xwindows.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c xwindows.cpp  -fPIC -DPIC -o .libs/xwindows.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o x86_dep.lo x86_dep.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c x86_dep.cpp  -fPIC -DPIC -o .libs/x86_dep.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"     -c -o x86assembly_gas64.lo x86assembly_gas64.S
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -c x86assembly_gas64.S  -fPIC -DPIC -o .libs/x86assembly_gas64.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -O3   -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\"    -O3 -c -o elfexport.lo elfexport.cpp
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -O3 -Wall -DMODULEDIR=\"/nix/store/zwl68v76nxdk3f9d20cmmppbxk7b6nss-polyml-5.9.1/lib/polyml/modules\" -O3 -c elfexport.cpp  -fPIC -DPIC -o .libs/elfexport.o
In file included from [01m[Kelfexport.cpp:98[m[K:
[01m[K/nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/asm/elf.h:14:15:[m[K [01;31m[Kerror: [m[Kexpected constructor, destructor, or type conversion before '[01m[K([m[K' token
   14 | _Static_assert[01;31m[K([m[Ksizeof(struct x86_xfeat_component) % 4 == 0, "x86_xfeat_component is not aligned");
      |               [01;31m[K^[m[K
make[2]: *** [Makefile:766: elfexport.lo] Error 1
make[2]: Leaving directory '/build/source/libpolyml'
make[1]: *** [Makefile:710: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:469: all] Error 2

```
## Additional context

## Metadata

## Notify maintainers
@maggesi @KoviRobi

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371924
