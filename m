From: "Yumekui" <Yumekui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: asymptote on Darwin
Date: Mon, 13 Jan 2025 07:28:44 +0000
Message-ID: <373106.c2586374012@nixpkgs.nixlore.dev>
In-Reply-To: <373106@nixpkgs.nixlore.dev>
References: <373106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373106#issuecomment-2586374012
X-GitHub-Login: Yumekui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Build log for asymptote-2.95 with no `postConfigure`
```
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/nlwnhz7vpcz6p7s61mxczcj87z1bl41g-asymptote-2.95.src.tgz
source root is asymptote-2.95
setting SOURCE_DATE_EPOCH to timestamp 1732526630 of file asymptote-2.95/asy.list
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force 
configure.ac:445: warning: underquoted definition of ENABLE_LSP_MACRO
configure.ac:445:   run info Automake 'Extending aclocal'
configure.ac:445:   or see https://www.gnu.org/software/automake/manual/automake.html#Extending-aclocal
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/7iq63vpgry5kwrsnid9wvm2bdpcdi72k-autoconf-2.72/bin/autoconf --force
autoreconf: running: /nix/store/7iq63vpgry5kwrsnid9wvm2bdpcdi72k-autoconf-2.72/bin/autoheader --force
autoreconf: configure.ac: not using Automake
autoreconf: './install-sh' is updated
autoreconf: Leaving directory '.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/5wjj1f3pa1ndi3kvskm1fcs9kdy2xajf-bash-5.2p37/bin/sh"
configure flags: --disable-static --prefix=/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95 --bindir=/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/bin --sbindir=/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/sbin --includedir=/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include --oldincludedir=/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include --mandir=/nix/store/p5mpjclrxyfcqphdrfg98jzm009f4yj4-asymptote-2.95-man/share/man --infodir=/nix/store/v7pczxj3q98pj83gags057aqkfkxh43g-asymptote-2.95-info/share/info --docdir=/nix/store/wkkbl752643hjq313093ldyrvhz1myjr-asymptote-2.95-doc/share/doc/asymptote --libdir=/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/lib --libexecdir=/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/libexec --localedir=/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/share/locale --with-latex=/nix/store/4hi4rzk76pna4zkzcv045xrpqgkc1k7s-asymptote-2.95-tex/tex/latex --with-context=/nix/store/4hi4rzk76pna4zkzcv045xrpqgkc1k7s-asymptote-2.95-tex/tex/context/third --enable-gc=system --enable-xdr=no
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether clang accepts -g... yes
checking for clang option to enable C11 features... none needed
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking whether byte ordering is bigendian... no
checking build system type... aarch64-apple-darwin24.2.0
checking host system type... aarch64-apple-darwin24.2.0
checking target system type... aarch64-apple-darwin24.2.0
Compiling with -std=c++17
checking for texi2dvi... texi2dvi
configure: Using /nix/store/4hi4rzk76pna4zkzcv045xrpqgkc1k7s-asymptote-2.95-tex/tex/latex/asymptote for LaTeX style file
configure: Using /nix/store/4hi4rzk76pna4zkzcv045xrpqgkc1k7s-asymptote-2.95-tex/tex/context/third/asymptote for ConTeXT style file
checking whether the compiler supports GNU C++... yes
checking whether clang++ accepts -g... yes
checking for clang++ option to enable C++11 features... none needed
checking for flex... flex
checking for lex output file root... lex.yy
checking for lex library... none needed
checking whether yytext is a pointer... yes
checking whether the compiler supports GNU C++... (cached) yes
checking whether clang++ accepts -g... (cached) yes
checking for clang++ option to enable C++11 features... (cached) none needed
checking for a BSD-compatible install... /nix/store/p9m0bsw49c5m6wnm3m4fs97yx5rxcmfj-coreutils-9.5/bin/install -c
checking for gcc... (cached) clang
checking whether the compiler supports GNU C... (cached) yes
checking whether clang accepts -g... (cached) yes
checking for clang option to enable C11 features... (cached) none needed
checking whether make sets $(MAKE)... yes
checking for bison... yes
checking for flex... yes
checking for gc-8.2.4.tar.gz... yes
checking for gc.h... yes
checking for GC_malloc in -lgc... yes
configure: enabling system Boehm Garbage Collector
checking for deflate in -lz... yes
checking whether pthreads work with -pthread... yes
checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
checking if more special flags are required for pthreads... -D_THREAD_SAFE
checking for PTHREAD_PRIO_INHERIT... yes
checking for stackoverflow_install_handler in -lsigsegv... yes
checking for sched_yield in -lrt... no
checking for opendir in -lboost_filesystem... yes
checking for pthread_attr_getdetachstate in -lboost_thread... yes
./configure: line 7953: test: too many arguments
configure: *** Could not find GNU readline 4.3 or later: will compile without readline support ***
checking for readline in -ledit... no
checking for editline/readline.h... no
configure: Checking tinfo for function tgetent... PKG_FLAGS: -L/nix/store/0q652rqzd86cnllgmkx2n7b3c7434jx8-ncurses-6.4.20221231/lib -Wl,-search_paths_first -lncursesw
checking for tgetent in -ltinfo... yes
checking for ncurses/curses.h... yes
configure: Checking ncurses for function setupterm... PKG_FLAGS: -L/nix/store/0q652rqzd86cnllgmkx2n7b3c7434jx8-ncurses-6.4.20221231/lib -Wl,-search_paths_first -lncursesw
checking for setupterm in -lncurses... yes
checking for curl/curl.h... yes
configure: Checking curl for function curl_easy_init... PKG_FLAGS: -L/nix/store/ifcj5pbackbazl7b91g64m3kbd4v1q01-curl-8.11.0/lib -lcurl
checking for curl_easy_init in -lcurl... yes
checking for fftw3.h... yes
configure: Checking fftw3 for function fftw_execute... PKG_FLAGS: -L/nix/store/w7shk74icbm9dpf2xz9rnq5gy2kb8knx-fftw-double-3.3.10/lib -lfftw3
checking for fftw_execute in -lfftw3... yes
checking for Eigen/Dense... yes
checking for sys/wait.h that is POSIX.1 compatible... yes
checking for fenv.h... yes
checking for stddef.h... yes
checking for libintl.h... yes
checking for fpu_control.h... no
checking for feenableexcept... no
checking for gsl/gsl_sf.h... yes
configure: Checking gsl for function gsl_sf_debye_6... PKG_FLAGS: -L/nix/store/yaxcw5z8fdmsi0skzv80hgrqnyndqjdb-gsl-2.8/lib -lgsl -lgslcblas -lm
checking for gsl_sf_debye_6 in -lgsl... yes
checking for glm/glm.hpp... yes
checking for ncurses/curses.h... (cached) yes
checking for ncurses/curses.h... (cached) yes
checking for GC_throw_bad_alloc in -lgccpp... no
checking for OpenGL/gl.h... yes
checking for GLUT/glut.h... yes
checking for pid_t... yes
checking for size_t... yes
checking for ptrdiff_t... yes
checking for long long... yes
checking for long... yes
checking for an ANSI C-conforming const... yes
checking for inline... inline
checking for vfork.h... no
checking for fork... yes
checking for vfork... yes
checking for working fork... yes
checking for working vfork... (cached) yes
checking for dup2... yes
checking for floor... yes
checking for memset... yes
checking for strchr... yes
checking for tgamma... yes
checking for lgamma... yes
checking for memrchr... no
checking for popcount... no
checking for strftime... yes
checking for error_at_line... no
checking for declarations of fseeko and ftello... yes
checking for strptime... yes
checking for strnlen... yes
configure: creating ./config.status
config.status: creating Makefile
config.status: creating doc/Makefile
config.status: creating doc/png/Makefile
config.status: creating config.h
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j8 SHELL=/nix/store/5wjj1f3pa1ndi3kvskm1fcs9kdy2xajf-bash-5.2p37/bin/bash
Creating path.d
Creating drawpath.d
Creating camperror.d
Creating picture.d
Creating texfile.d
Creating drawlabel.d
Creating psfile.d
Creating util.d
Creating guide.d
Creating settings.d
Creating flatguide.d
Creating knot.d
Creating drawfill.d
Creating path3.d
Creating drawpath3.d
Creating drawsurface.d
Creating beziercurve.d
Creating bezierpatch.d
Creating pen.d
Creating pipestream.d
perl ./opsymbols.pl --campfile camp.l --output opsymbols.h
Generating types.d from types.cc
Generating builtin.d from builtin.cc
Generating gsl.d from gsl.cc
Creating PRCbitStream.d
Creating oPRCFile.d
Creating PRCdouble.d
Creating writePRC.d
Creating tinyexr_impl.d
Creating env.d
Creating genv.d
Creating stm.d
Creating dec.d
Creating errormsg.d
Creating callable.d
Creating name.d
Creating symbol.d
Creating entry.d
Creating exp.d
Creating newexp.d
Creating stack.d
Creating exithandlers.d
Creating camp.tab.d
Creating lex.yy.d
Creating access.d
Creating virtualfieldaccess.d
Creating absyn.d
Creating record.d
Creating interact.d
Creating fileio.d
Creating fftw++asy.d
Creating parallel.d
Creating simpson.d
Creating coder.d
Creating coenv.d
Creating impdatum.d
Creating locate.d
Creating asyparser.d
Creating program.d
Creating application.d
Creating varinit.d
Creating fundec.d
Creating refaccess.d
Creating envcompleter.d
Creating asyprocess.d
Creating constructor.d
Creating array.d
Creating memory.d
Creating Delaunay.d
Creating predicates.d
Creating glrender.d
Creating tr.d
Creating shaders.d
Creating jsfile.d
Creating v3dfile.d
Creating EXRFiles.d
Creating GLTextures.d
Creating lspserv.d
Creating symbolmaps.d
Creating win32helpers.d
Creating win32xdr.d
Creating win32pipestream.d
Creating xstream.d
Creating main.d
perl ./runtime.pl --prefix runtime --opsym-file opsymbols.h \
	--runtime-base-file runtimebase.in \
	--src-template-dir . \
	--header-out-dir . \
	--src-out-dir .
perl ./runtime.pl --prefix runbacktrace --opsym-file opsymbols.h \
	--runtime-base-file runtimebase.in \
	--src-template-dir . \
	--header-out-dir . \
	--src-out-dir .
perl ./runtime.pl --prefix runpicture --opsym-file opsymbols.h \
	--runtime-base-file runtimebase.in \
	--src-template-dir . \
	--header-out-dir . \
	--src-out-dir .
perl ./runtime.pl --prefix runlabel --opsym-file opsymbols.h \
	--runtime-base-file runtimebase.in \
	--src-template-dir . \
	--header-out-dir . \
	--src-out-dir .
perl ./runtime.pl --prefix runhistory --opsym-file opsymbols.h \
	--runtime-base-file runtimebase.in \
	--src-template-dir . \
	--header-out-dir . \
	--src-out-dir .
perl ./runtime.pl --prefix runarray --opsym-file opsymbols.h \
	--runtime-base-file runtimebase.in \
	--src-template-dir . \
	--header-out-dir . \
	--src-out-dir .
perl ./runtime.pl --prefix runfile --opsym-file opsymbols.h \
	--runtime-base-file runtimebase.in \
	--src-template-dir . \
	--header-out-dir . \
	--src-out-dir .
perl ./runtime.pl --prefix runsystem --opsym-file opsymbols.h \
	--runtime-base-file runtimebase.in \
	--src-template-dir . \
	--header-out-dir . \
	--src-out-dir .
perl ./runtime.pl --prefix runpair --opsym-file opsymbols.h \
	--runtime-base-file runtimebase.in \
	--src-template-dir . \
	--header-out-dir . \
	--src-out-dir .
perl ./runtime.pl --prefix runtriple --opsym-file opsymbols.h \
	--runtime-base-file runtimebase.in \
	--src-template-dir . \
	--header-out-dir . \
	--src-out-dir .
perl ./runtime.pl --prefix runpath --opsym-file opsymbols.h \
	--runtime-base-file runtimebase.in \
	--src-template-dir . \
	--header-out-dir . \
	--src-out-dir .
perl ./runtime.pl --prefix runpath3d --opsym-file opsymbols.h \
	--runtime-base-file runtimebase.in \
	--src-template-dir . \
	--header-out-dir . \
	--src-out-dir .
perl ./runtime.pl --prefix runstring --opsym-file opsymbols.h \
	--runtime-base-file runtimebase.in \
	--src-template-dir . \
	--header-out-dir . \
	--src-out-dir .
perl ./runtime.pl --prefix runmath --opsym-file opsymbols.h \
	--runtime-base-file runtimebase.in \
	--src-template-dir . \
	--header-out-dir . \
	--src-out-dir .
Generating runlabel.d from runlabel.cc
Generating runpicture.d from runpicture.cc
Generating runbacktrace.d from runbacktrace.cc
Generating runtime.d from runtime.cc
Generating runarray.d from runarray.cc
Generating runhistory.d from runhistory.cc
Generating runsystem.d from runsystem.cc
Generating runfile.d from runfile.cc
Generating runpair.d from runpair.cc
Generating runpath.d from runpath.cc
Generating runtriple.d from runtriple.cc
Generating runpath3d.d from runpath3d.cc
Generating runstring.d from runstring.cc
Generating runmath.d from runmath.cc
Generating runpicture.raw.i from runpicture.cc
Generating runbacktrace.raw.i from runbacktrace.cc
Generating runtime.raw.i from runtime.cc
Generating runlabel.raw.i from runlabel.cc
Generating runhistory.raw.i from runhistory.cc
Generating runarray.raw.i from runarray.cc
Generating runsystem.raw.i from runsystem.cc
Generating runfile.raw.i from runfile.cc
Generating runpair.raw.i from runpair.cc
Generating runtriple.raw.i from runtriple.cc
Generating runpath.raw.i from runpath.cc
Generating runpath3d.raw.i from runpath3d.cc
Generating runstring.raw.i from runstring.cc
Generating runmath.raw.i from runmath.cc
Generating types.raw.i from types.cc
Generating builtin.raw.i from builtin.cc
Generating gsl.raw.i from gsl.cc
perl ./findsym.pl allsymbols.h runtime.raw.i runbacktrace.raw.i runpicture.raw.i runlabel.raw.i runhistory.raw.i runarray.raw.i runfile.raw.i runsystem.raw.i runpair.raw.i runtriple.raw.i runpath.raw.i runpath3d.raw.i runstring.raw.i runmath.raw.i types.raw.i builtin.raw.i gsl.raw.i
Creating symbol.d
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o camperror.o -c camperror.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o path.o -c path.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o drawpath.o -c drawpath.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o drawlabel.o -c drawlabel.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o picture.o -c picture.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o psfile.o -c psfile.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o texfile.o -c texfile.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o util.o -c util.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o settings.o -c settings.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o guide.o -c guide.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o flatguide.o -c flatguide.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o knot.o -c knot.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o drawfill.o -c drawfill.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o path3.o -c path3.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o drawpath3.o -c drawpath3.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o drawsurface.o -c drawsurface.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o beziercurve.o -c beziercurve.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o bezierpatch.o -c bezierpatch.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o pen.o -c pen.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o pipestream.o -c pipestream.cc
perl findsym.pl runtime.symbols.h runtime.raw.i
perl findsym.pl runbacktrace.symbols.h runbacktrace.raw.i
perl findsym.pl runpicture.symbols.h runpicture.raw.i
perl findsym.pl runlabel.symbols.h runlabel.raw.i
perl findsym.pl runhistory.symbols.h runhistory.raw.i
perl findsym.pl runarray.symbols.h runarray.raw.i
perl findsym.pl runfile.symbols.h runfile.raw.i
perl findsym.pl runsystem.symbols.h runsystem.raw.i
perl findsym.pl runpair.symbols.h runpair.raw.i
perl findsym.pl runtriple.symbols.h runtriple.raw.i
perl findsym.pl runpath.symbols.h runpath.raw.i
perl findsym.pl runpath3d.symbols.h runpath3d.raw.i
perl findsym.pl runstring.symbols.h runstring.raw.i
perl findsym.pl runmath.symbols.h runmath.raw.i
perl findsym.pl types.symbols.h types.raw.i
perl findsym.pl builtin.symbols.h builtin.raw.i
perl findsym.pl gsl.symbols.h gsl.raw.i
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o PRCbitStream.o -c prc/PRCbitStream.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o oPRCFile.o -c prc/oPRCFile.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o PRCdouble.o -c prc/PRCdouble.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o writePRC.o -c prc/writePRC.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o tinyexr_impl.o -c thirdparty_impl/tinyexr_impl/src/tinyexr_impl.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o env.o -c env.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o genv.o -c genv.cc
[1mprc/writePRC.cc:1379:67: [0m[0;1;35mwarning: [0m[1mvariable length arrays in C++ are a Clang extension [-Wvla-cxx-extension][0m
 1379 |    itriple compressed_control_point[number_of_control_point_in_u][number_of_control_point_in_v];[0m
      | [0;1;32m                                                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1mprc/writePRC.cc:1379:67: [0m[0;1;36mnote: [0minitializer of 'number_of_control_point_in_v' is not a constant expression[0m
[1mprc/writePRC.cc:1368:19: [0m[0;1;36mnote: [0mdeclared here[0m
 1368 |    [0;34mconst[0m uint32_t number_of_control_point_in_v = degree_in_v + [0;32m1[0m;[0m
      | [0;1;32m                  ^
[0m[1mprc/writePRC.cc:1379:37: [0m[0;1;35mwarning: [0m[1mvariable length arrays in C++ are a Clang extension [-Wvla-cxx-extension][0m
 1379 |    itriple compressed_control_point[number_of_control_point_in_u][number_of_control_point_in_v];[0m
      | [0;1;32m                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1mprc/writePRC.cc:1379:37: [0m[0;1;36mnote: [0minitializer of 'number_of_control_point_in_u' is not a constant expression[0m
[1mprc/writePRC.cc:1367:19: [0m[0;1;36mnote: [0mdeclared here[0m
 1367 |    [0;34mconst[0m uint32_t number_of_control_point_in_u = degree_in_u + [0;32m1[0m;[0m
      | [0;1;32m                  ^
[0m[1mprc/writePRC.cc:1380:62: [0m[0;1;35mwarning: [0m[1mvariable length arrays in C++ are a Clang extension [-Wvla-cxx-extension][0m
 1380 |    uint32_t control_point_type[number_of_control_point_in_u][number_of_control_point_in_v];[0m
      | [0;1;32m                                                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1mprc/writePRC.cc:1380:62: [0m[0;1;36mnote: [0minitializer of 'number_of_control_point_in_v' is not a constant expression[0m
[1mprc/writePRC.cc:1368:19: [0m[0;1;36mnote: [0mdeclared here[0m
 1368 |    [0;34mconst[0m uint32_t number_of_control_point_in_v = degree_in_v + [0;32m1[0m;[0m
      | [0;1;32m                  ^
[0m[1mprc/writePRC.cc:1380:32: [0m[0;1;35mwarning: [0m[1mvariable length arrays in C++ are a Clang extension [-Wvla-cxx-extension][0m
 1380 |    uint32_t control_point_type[number_of_control_point_in_u][number_of_control_point_in_v];[0m
      | [0;1;32m                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1mprc/writePRC.cc:1380:32: [0m[0;1;36mnote: [0minitializer of 'number_of_control_point_in_u' is not a constant expression[0m
[1mprc/writePRC.cc:1367:19: [0m[0;1;36mnote: [0mdeclared here[0m
 1367 |    [0;34mconst[0m uint32_t number_of_control_point_in_u = degree_in_u + [0;32m1[0m;[0m
      | [0;1;32m                  ^
[0mclang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o stm.o -c stm.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o dec.o -c dec.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o errormsg.o -c errormsg.cc
4 warnings generated.
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o callable.o -c callable.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o name.o -c name.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o symbol.o -c symbol.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o entry.o -c entry.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o exp.o -c exp.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o newexp.o -c newexp.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o stack.o -c stack.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o exithandlers.o -c exithandlers.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o camp.tab.o -c camp.tab.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o lex.yy.o -c lex.yy.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o access.o -c access.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o virtualfieldaccess.o -c virtualfieldaccess.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o absyn.o -c absyn.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o record.o -c record.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o interact.o -c interact.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o fileio.o -c fileio.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o fftw++asy.o -c fftw++asy.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o parallel.o -c parallel.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o simpson.o -c simpson.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o coder.o -c coder.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o coenv.o -c coenv.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o impdatum.o -c impdatum.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o locate.o -c locate.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o asyparser.o -c asyparser.cc
[1mfileio.cc:428:6: [0m[0;1;31merror: [0m[1muse of undeclared identifier 'igzxfile'[0m
  428 | [0;34mvoid[0m igzxfile::open()[0m
      | [0;1;32m     ^
[0m[1mfileio.cc:445:6: [0m[0;1;31merror: [0m[1muse of undeclared identifier 'igzxfile'[0m
  445 | [0;34mvoid[0m igzxfile::closeFile()[0m
      | [0;1;32m     ^
[0mclang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o program.o -c program.cc
clang++ -DHAVE_CONFIG_H  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD -Wall   -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include -D_DARWIN_C_SOURCE -DNCURSES_WIDECHAR -I/nix/store/5wkj7cvkzlz1q74x75c75wagb67z0x5q-ncurses-6.4.20221231-dev/include  -I/nix/store/cyb3gr0izr4sp4kmnrgdjjmckrgd5dal-fftw-double-3.3.10-dev/include -I/nix/store/wsfqfrswz22ycnx4w6hd7pg8cmsifrkg-eigen-3.4.0/include/eigen3 -I/nix/store/mdy0b6lg006prhn5h3m8ppi1rmyrh84n-gsl-2.8-dev/include -I.  -I/nix/store/cy44jnm72ijghg1cj52b58dp7pck5cfa-asymptote-2.95/include/gc -I/usr/include/gc -Itinyexr  -Ibackports/glew/include  -std=c++17 -g -O2 -Ibackports/optional/include -Iprc/include -ILspCpp/include -I. -o application.o -c application.cc
2 errors generated.
make: *** [Makefile:436: fileio.o] Fehler 1
make: *** Es wird auf noch nicht beendete Prozesse gewartet …
```
## Potential fix
Removing the following line lets the build run successfully, but I'm not sure what the consequences are: https://github.com/NixOS/nixpkgs/blob/c4ae74f26949c862e151a505a7212f5dd6e2fb11/pkgs/tools/graphics/asymptote/default.nix#L172
