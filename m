From: "rossnomann" <rossnomann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libfishsound
Date: Sun, 29 Dec 2024 12:57:17 +0000
Message-ID: <369109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369109
X-GitHub-Login: rossnomann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *libfishsound*

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/p3ap4ilvbkq3sypfnbbggbyv9ggf2dr8-libfishsound-1.0.0.tar.gz
source root is libfishsound-1.0.0
setting SOURCE_DATE_EPOCH to timestamp 1265204121 of file libfishsound-1.0.0/config.h.in
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./ltmain.sh
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/52hlizjni0vm736gs7wbib0qrvna09n4-libfishsound-1.0.0
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking target system type... x86_64-pc-linux-gnu
checking for a BSD-compatible install... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/mkdir -p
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
checking how to run the C preprocessor... gcc -E
checking for a BSD-compatible install... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/install -c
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
checking whether the shell understands some XSI constructs... yes
checking whether the shell understands "+="... yes
checking for ld option to reload object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for ar... ar
checking for strip... strip
checking for ranlib... ranlib
checking command to parse nm output from gcc object... ok
./configure: line 6054: /usr/bin/file: No such file or directory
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
checking for dlfcn.h... yes
checking for objdir... .libs
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking whether make sets $(MAKE)... (cached) yes
checking for an ANSI C-conforming const... yes
checking whether byte ordering is bigendian... no
checking for stdint.h... (cached) yes
checking for uintptr_t... yes
checking for pkg-config... yes
checking for doxygen... false
configure: WARNING: *** doxygen not found, docs will not be built
checking pkg-config is at least version 0.9.0... yes
checking for VORBIS... yes
checking for VORBISENC... yes
checking for SPEEX... yes
checking for speex_decode_int in -lspeex... yes
checking for speex_lib_get_mode in -lspeex... yes
checking for FLAC... yes
checking for FLAC__stream_decoder_init_stream in -lFLAC... yes
checking for OGGZ... no
checking for oggz_open in -loggz... no
checking for SNDFILE... no
configure: creating ./config.status
config.status: creating Makefile
config.status: creating doc/Makefile
config.status: creating doc/Doxyfile
config.status: creating include/Makefile
config.status: creating include/fishsound/Makefile
config.status: creating src/Makefile
config.status: creating src/libfishsound/Version_script
config.status: creating src/libfishsound/Makefile
config.status: creating src/tests/Makefile
config.status: creating src/examples/Makefile
config.status: creating fishsound.pc
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands

------------------------------------------------------------------------
  libfishsound 1.0.0:  Automatic configuration OK.

  General configuration:

    Experimental code: ........... no
    Decoding support: ............ yes
    Encoding support: ............ yes

  Library configuration (./src/libfishsound):

    FLAC support: ................ yes (1.1.3)
    Speex support: ............... yes (1.1.x)
    Vorbis support: .............. yes

  Example programs (./src/examples):

    (none; liboggz and libsndfile required)

  Installation paths:

    libfishsound: ................ /nix/store/52hlizjni0vm736gs7wbib0qrvna09n4-libfishsound-1.0.0/lib
    C header files: .............. /nix/store/52hlizjni0vm736gs7wbib0qrvna09n4-libfishsound-1.0.0/include/fishsound
    Documentation: ............... /nix/store/52hlizjni0vm736gs7wbib0qrvna09n4-libfishsound-1.0.0/share/doc/libfishsound

  Building:

    Type 'make' to compile libfishsound.

    Type 'make install' to install libfishsound.

    Type 'make check' to run test suite (Valgrind testing not enabled)

  Example programs will be built but not installed.
------------------------------------------------------------------------

Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
make  all-recursive
make[1]: Entering directory '/build/libfishsound-1.0.0'
Making all in doc
make[2]: Entering directory '/build/libfishsound-1.0.0/doc'
echo "*** Warning: Doxygen not found; documentation will not be built."
*** Warning: Doxygen not found; documentation will not be built.
touch doxygen-build.stamp
make[2]: Leaving directory '/build/libfishsound-1.0.0/doc'
Making all in include
make[2]: Entering directory '/build/libfishsound-1.0.0/include'
Making all in fishsound
make[3]: Entering directory '/build/libfishsound-1.0.0/include/fishsound'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/libfishsound-1.0.0/include/fishsound'
make[3]: Entering directory '/build/libfishsound-1.0.0/include'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/build/libfishsound-1.0.0/include'
make[2]: Leaving directory '/build/libfishsound-1.0.0/include'
Making all in src
make[2]: Entering directory '/build/libfishsound-1.0.0/src'
Making all in libfishsound
make[3]: Entering directory '/build/libfishsound-1.0.0/src/libfishsound'
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../../libtool --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../..  -I../.. -I../../include -I/nix/store/ab6x3d6j65gvskz2wk15v19d7xr4s1ni-libvorbis-1.3.7-dev/include -I/nix/store/2cybizmvsmd9nwhn3sz8kzfr8parwk6v-speex-1.2.1-dev/include -I/nix/store/8qmqkgvq04nflxqhnfn30yp484xlwr08-flac-1.4.3-dev/include   -Wall -pedantic -g -O2 -Wall -Wextra -g -std=gnu99 -Wdeclaration-after-statement -Wno-unused -c -o fishsound.lo fishsound.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -I../.. -I../../include -I/nix/store/ab6x3d6j65gvskz2wk15v19d7xr4s1ni-libvorbis-1.3.7-dev/include -I/nix/store/2cybizmvsmd9nwhn3sz8kzfr8parwk6v-speex-1.2.1-dev/include -I/nix/store/8qmqkgvq04nflxqhnfn30yp484xlwr08-flac-1.4.3-dev/include -Wall -pedantic -g -O2 -Wall -Wextra -g -std=gnu99 -Wdeclaration-after-statement -Wno-unused -c fishsound.c  -fPIC -DPIC -o .libs/fishsound.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../../libtool --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../..  -I../.. -I../../include -I/nix/store/ab6x3d6j65gvskz2wk15v19d7xr4s1ni-libvorbis-1.3.7-dev/include -I/nix/store/2cybizmvsmd9nwhn3sz8kzfr8parwk6v-speex-1.2.1-dev/include -I/nix/store/8qmqkgvq04nflxqhnfn30yp484xlwr08-flac-1.4.3-dev/include   -Wall -pedantic -g -O2 -Wall -Wextra -g -std=gnu99 -Wdeclaration-after-statement -Wno-unused -c -o decode.lo decode.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -I../.. -I../../include -I/nix/store/ab6x3d6j65gvskz2wk15v19d7xr4s1ni-libvorbis-1.3.7-dev/include -I/nix/store/2cybizmvsmd9nwhn3sz8kzfr8parwk6v-speex-1.2.1-dev/include -I/nix/store/8qmqkgvq04nflxqhnfn30yp484xlwr08-flac-1.4.3-dev/include -Wall -pedantic -g -O2 -Wall -Wextra -g -std=gnu99 -Wdeclaration-after-statement -Wno-unused -c decode.c  -fPIC -DPIC -o .libs/decode.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../../libtool --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../..  -I../.. -I../../include -I/nix/store/ab6x3d6j65gvskz2wk15v19d7xr4s1ni-libvorbis-1.3.7-dev/include -I/nix/store/2cybizmvsmd9nwhn3sz8kzfr8parwk6v-speex-1.2.1-dev/include -I/nix/store/8qmqkgvq04nflxqhnfn30yp484xlwr08-flac-1.4.3-dev/include   -Wall -pedantic -g -O2 -Wall -Wextra -g -std=gnu99 -Wdeclaration-after-statement -Wno-unused -c -o encode.lo encode.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -I../.. -I../../include -I/nix/store/ab6x3d6j65gvskz2wk15v19d7xr4s1ni-libvorbis-1.3.7-dev/include -I/nix/store/2cybizmvsmd9nwhn3sz8kzfr8parwk6v-speex-1.2.1-dev/include -I/nix/store/8qmqkgvq04nflxqhnfn30yp484xlwr08-flac-1.4.3-dev/include -Wall -pedantic -g -O2 -Wall -Wextra -g -std=gnu99 -Wdeclaration-after-statement -Wno-unused -c encode.c  -fPIC -DPIC -o .libs/encode.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../../libtool --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../..  -I../.. -I../../include -I/nix/store/ab6x3d6j65gvskz2wk15v19d7xr4s1ni-libvorbis-1.3.7-dev/include -I/nix/store/2cybizmvsmd9nwhn3sz8kzfr8parwk6v-speex-1.2.1-dev/include -I/nix/store/8qmqkgvq04nflxqhnfn30yp484xlwr08-flac-1.4.3-dev/include   -Wall -pedantic -g -O2 -Wall -Wextra -g -std=gnu99 -Wdeclaration-after-statement -Wno-unused -c -o comments.lo comments.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -I../.. -I../../include -I/nix/store/ab6x3d6j65gvskz2wk15v19d7xr4s1ni-libvorbis-1.3.7-dev/include -I/nix/store/2cybizmvsmd9nwhn3sz8kzfr8parwk6v-speex-1.2.1-dev/include -I/nix/store/8qmqkgvq04nflxqhnfn30yp484xlwr08-flac-1.4.3-dev/include -Wall -pedantic -g -O2 -Wall -Wextra -g -std=gnu99 -Wdeclaration-after-statement -Wno-unused -c comments.c  -fPIC -DPIC -o .libs/comments.o
comments.c: In function 'fish_sound_comments_free':
comments.c:426:40: warning: cast between incompatible function types from 'void (*)(FishSoundComment *)' {aka 'void (*)(struct _FishSoundComment *)'} to 'int (*)(void *)' [-Wcast-function-type]
  426 |   fs_vector_foreach (fsound->comments, (FishSoundFunc)fs_comment_free);
      |                                        ^
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../../libtool --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../..  -I../.. -I../../include -I/nix/store/ab6x3d6j65gvskz2wk15v19d7xr4s1ni-libvorbis-1.3.7-dev/include -I/nix/store/2cybizmvsmd9nwhn3sz8kzfr8parwk6v-speex-1.2.1-dev/include -I/nix/store/8qmqkgvq04nflxqhnfn30yp484xlwr08-flac-1.4.3-dev/include   -Wall -pedantic -g -O2 -Wall -Wextra -g -std=gnu99 -Wdeclaration-after-statement -Wno-unused -c -o speex.lo speex.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -I../.. -I../../include -I/nix/store/ab6x3d6j65gvskz2wk15v19d7xr4s1ni-libvorbis-1.3.7-dev/include -I/nix/store/2cybizmvsmd9nwhn3sz8kzfr8parwk6v-speex-1.2.1-dev/include -I/nix/store/8qmqkgvq04nflxqhnfn30yp484xlwr08-flac-1.4.3-dev/include -Wall -pedantic -g -O2 -Wall -Wextra -g -std=gnu99 -Wdeclaration-after-statement -Wno-unused -c speex.c  -fPIC -DPIC -o .libs/speex.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../../libtool --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../..  -I../.. -I../../include -I/nix/store/ab6x3d6j65gvskz2wk15v19d7xr4s1ni-libvorbis-1.3.7-dev/include -I/nix/store/2cybizmvsmd9nwhn3sz8kzfr8parwk6v-speex-1.2.1-dev/include -I/nix/store/8qmqkgvq04nflxqhnfn30yp484xlwr08-flac-1.4.3-dev/include   -Wall -pedantic -g -O2 -Wall -Wextra -g -std=gnu99 -Wdeclaration-after-statement -Wno-unused -c -o vorbis.lo vorbis.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -I../.. -I../../include -I/nix/store/ab6x3d6j65gvskz2wk15v19d7xr4s1ni-libvorbis-1.3.7-dev/include -I/nix/store/2cybizmvsmd9nwhn3sz8kzfr8parwk6v-speex-1.2.1-dev/include -I/nix/store/8qmqkgvq04nflxqhnfn30yp484xlwr08-flac-1.4.3-dev/include -Wall -pedantic -g -O2 -Wall -Wextra -g -std=gnu99 -Wdeclaration-after-statement -Wno-unused -c vorbis.c  -fPIC -DPIC -o .libs/vorbis.o
/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../../libtool --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../..  -I../.. -I../../include -I/nix/store/ab6x3d6j65gvskz2wk15v19d7xr4s1ni-libvorbis-1.3.7-dev/include -I/nix/store/2cybizmvsmd9nwhn3sz8kzfr8parwk6v-speex-1.2.1-dev/include -I/nix/store/8qmqkgvq04nflxqhnfn30yp484xlwr08-flac-1.4.3-dev/include   -Wall -pedantic -g -O2 -Wall -Wextra -g -std=gnu99 -Wdeclaration-after-statement -Wno-unused -c -o flac.lo flac.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -I../.. -I../../include -I/nix/store/ab6x3d6j65gvskz2wk15v19d7xr4s1ni-libvorbis-1.3.7-dev/include -I/nix/store/2cybizmvsmd9nwhn3sz8kzfr8parwk6v-speex-1.2.1-dev/include -I/nix/store/8qmqkgvq04nflxqhnfn30yp484xlwr08-flac-1.4.3-dev/include -Wall -pedantic -g -O2 -Wall -Wextra -g -std=gnu99 -Wdeclaration-after-statement -Wno-unused -c flac.c  -fPIC -DPIC -o .libs/flac.o
flac.c: In function 'fs_flac_decode_header':
flac.c:253:8: error: passing argument 2 of 'FLAC__stream_decoder_init_stream' from incompatible pointer type [-Wincompatible-pointer-types]
  253 |        fs_flac_read_callback,
      |        ^~~~~~~~~~~~~~~~~~~~~
      |        |
      |        FLAC__StreamDecoderReadStatus (*)(const FLAC__StreamDecoder *, FLAC__byte *, unsigned int *, void *) {aka FLAC__StreamDecoderReadStatus (*)(const FLAC__StreamDecoder *, unsigned char *, unsigned int *, void *)}
In file included from /nix/store/8qmqkgvq04nflxqhnfn30yp484xlwr08-flac-1.4.3-dev/include/FLAC/all.h:43,
                 from flac.c:55:
/nix/store/8qmqkgvq04nflxqhnfn30yp484xlwr08-flac-1.4.3-dev/include/FLAC/stream_decoder.h:1092:41: note: expected 'FLAC__StreamDecoderReadCallback' {aka 'FLAC__StreamDecoderReadStatus (*)(const FLAC__StreamDecoder *, unsigned char *, long unsigned int *, void *)'} but argument is of type 'FLAC__StreamDecoderReadStatus (*)(const FLAC__StreamDecoder *, FLAC__byte *, unsigned int *, void *)' {aka 'FLAC__StreamDecoderReadStatus (*)(const FLAC__StreamDecoder *, unsigned char *, unsigned int *, void *)'}
 1092 |         FLAC__StreamDecoderReadCallback read_callback,
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~
flac.c:262:10: warning: comparison between 'FLAC__StreamDecoderInitStatus' and 'enum <anonymous>' [-Wenum-compare]
  262 |        ) != FLAC__STREAM_DECODER_SEARCH_FOR_METADATA)
      |          ^~
flac.c: In function 'fs_flac_enc_headers':
flac.c:597:8: error: passing argument 2 of 'FLAC__stream_encoder_init_stream' from incompatible pointer type [-Wincompatible-pointer-types]
  597 |        fs_flac_enc_write_callback,
      |        ^~~~~~~~~~~~~~~~~~~~~~~~~~
      |        |
      |        FLAC__StreamEncoderWriteStatus (*)(const FLAC__StreamEncoder *, const FLAC__byte *, unsigned int,  unsigned int,  unsigned int,  void *) {aka FLAC__StreamEncoderWriteStatus (*)(const FLAC__StreamEncoder *, const unsigned char *, unsigned int,  unsigned int,  unsigned int,  void *)}
In file included from /nix/store/8qmqkgvq04nflxqhnfn30yp484xlwr08-flac-1.4.3-dev/include/FLAC/all.h:44:
/nix/store/8qmqkgvq04nflxqhnfn30yp484xlwr08-flac-1.4.3-dev/include/FLAC/stream_encoder.h:1532:136: note: expected 'FLAC__StreamEncoderWriteCallback' {aka 'FLAC__StreamEncoderWriteStatus (*)(const FLAC__StreamEncoder *, const unsigned char *, long unsigned int,  unsigned int,  unsigned int,  void *)'} but argument is of type 'FLAC__StreamEncoderWriteStatus (*)(const FLAC__StreamEncoder *, const FLAC__byte *, unsigned int,  unsigned int,  unsigned int,  void *)' {aka 'FLAC__StreamEncoderWriteStatus (*)(const FLAC__StreamEncoder *, const unsigned char *, unsigned int,  unsigned int,  unsigned int,  void *)'}
 1532 | FLAC_API FLAC__StreamEncoderInitStatus FLAC__stream_encoder_init_stream(FLAC__StreamEncoder *encoder, FLAC__StreamEncoderWriteCallback write_callback, FLAC__StreamEncoderSeekCallback seek_callback, FLAC__StreamEncoderTellCallback tell_callback, FLAC__StreamEncoderMetadataCallback metadata_callback, void *client_data);
      |                                                                                                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~
flac.c:602:10: warning: comparison between 'FLAC__StreamEncoderInitStatus' and 'enum <anonymous>' [-Wenum-compare]
  602 |        ) != FLAC__STREAM_ENCODER_OK)
      |          ^~
make[3]: *** [Makefile:351: flac.lo] Error 1
make[3]: Leaving directory '/build/libfishsound-1.0.0/src/libfishsound'
make[2]: *** [Makefile:246: all-recursive] Error 1
make[2]: Leaving directory '/build/libfishsound-1.0.0/src'
make[1]: *** [Makefile:364: all-recursive] Error 1
make[1]: Leaving directory '/build/libfishsound-1.0.0'
make: *** [Makefile:275: all] Error 2
```
## Additional context

Looks like it is broken since 2024-12-27 'github:NixOS/nixpkgs/634fd46801442d760e09493a794c4f15db2d0cbb'

## Metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.11.11, NixOS, 25.05 (Warbler), 25.05pre-git`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.11`
- channels(root): `"nixos-23.11"`
- nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

## Notify maintainers

`meta.maintainers` is not specified.

As I can see the only noticeable change was made by @vandenoever at eb1ffda13c1ddd6a3766461a95eda1c6949aa57b which is initial commit for this package.
All other changes are related to documentation/formatting/etc.

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369109
