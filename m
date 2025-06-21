From: "Nairou" <Nairou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mpd 0.24.4
Date: Sat, 21 Jun 2025 12:29:32 +0000
Message-ID: <418728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418728
X-GitHub-Login: Nairou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

N/A. Regular rebuild, worked last week, failed this week.

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/301007525

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/dcvbh401frmfs6xlmc7g3s3ki5mnhdbz-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/rk6mnxkjw8yv918bj0lhjnzdvgmvvl1i-mpd-0.24.4 --libdir=/nix/store/rk6mnxkjw8yv918bj0lhjnzdvgmvvl1i-mpd-0.24.4/lib --libexecdir=/nix/store/rk6mnxkjw8yv918bj0lhjnzdvgmvvl1i-mpd-0.24.4/libexec --bindir=/nix/store/rk6mnxkjw8yv918bj0lhjnzdvgmvvl1i-mpd-0.24.4/bin --sbindir=/nix/store/rk6mnxkjw8yv918bj0lhjnzdvgmvvl1i-mpd-0.24.4/sbin --includedir=/nix/store/rk6mnxkjw8yv918bj0lhjnzdvgmvvl1i-mpd-0.24.4/include --mandir=/nix/store/vgd66f1dni49n24sriffkzg4pk9mas2d-mpd-0.24.4-man/share/man --infodir=/nix/store/rk6mnxkjw8yv918bj0lhjnzdvgmvvl1i-mpd-0.24.4/share/info --localedir=/nix/store/rk6mnxkjw8yv918bj0lhjnzdvgmvvl1i-mpd-0.24.4/share/locale -Dauto_features=disabled -Dwrap_mode=nodownload --buildtype=plain -Dtest=true -Dmanpages=true -Dhtml_manual=true -Dalsa=enabled -Dao=enabled -Daudiofile=enabled -Dbzip2=enabled -Dcdio_paranoia=enabled -Dcurl=enabled -Ddbus=enabled -Dexpat=enabled -Dfaad=enabled -Dffmpeg=enabled -Dflac=enabled -Dfluidsynth=enabled -Dgme=enabled -Dicu=enabled -Did3tag=enabled -Dio_uring=enabled -Djack=enabled -Dlame=enabled -Dlibmpdclient=enabled -Dlibsamplerate=enabled -Dmad=enabled -Dmikmod=enabled -Dmms=enabled -Dmpg123=enabled -Dnfs=enabled -Dopus=enabled -Dpcre=enabled -Dpipewire=enabled -Dpulse=enabled -Dqobuz=enabled -Dshout=enabled -Dsmbclient=enabled -Dsoxr=enabled -Dsqlite=enabled -Dsyslog=enabled -Dsystemd=enabled -Dudisks=enabled -Dvorbis=enabled -Dvorbisenc=enabled -Dwebdav=enabled -Dzeroconf=enabled -Dzzip=enabled -Ddocumentation=enabled -Dzeroconf=avahi -Dsystemd_system_unit_dir=etc/systemd/system -Dnlohmann_json=enabled
The Meson build system
Version: 1.8.0
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: mpd
Project version: 0.24.4
C compiler for the host machine: gcc (gcc 14.3.0 "gcc (GCC) 14.3.0")
C linker for the host machine: gcc ld.bfd 2.44
C++ compiler for the host machine: g++ (gcc 14.3.0 "g++ (GCC) 14.3.0")
C++ linker for the host machine: g++ ld.bfd 2.44
Host machine cpu family: x86_64
Host machine cpu: x86_64
Configuring Version.h using configuration
Compiler for C++ supports arguments -fvisibility=hidden: YES 
Compiler for C++ supports arguments -ffunction-sections: YES 
Compiler for C++ supports arguments -fdata-sections: YES 
Compiler for C supports arguments -fvisibility=hidden: YES 
Compiler for C supports arguments -ffunction-sections: YES 
Compiler for C supports arguments -fdata-sections: YES 
Compiler for C++ supports arguments -ffast-math: YES 
Compiler for C++ supports arguments -ftree-vectorize: YES 
Compiler for C++ supports arguments -Wcast-qual: YES 
Compiler for C++ supports arguments -Wdouble-promotion: YES 
Compiler for C++ supports arguments -Wmissing-declarations: YES 
Compiler for C++ supports arguments -Wshadow: YES 
Compiler for C++ supports arguments -Wunused: YES 
Compiler for C++ supports arguments -Wvla: YES 
Compiler for C++ supports arguments -Wwrite-strings: YES 
Compiler for C++ supports arguments -Wunreachable-code-aggressive: NO 
Compiler for C++ supports arguments -Wused-but-marked-unused: NO 
Compiler for C++ supports arguments -Wno-stringop-overflow: YES 
Compiler for C++ supports arguments -Wno-nan-infinity-disabled: NO 
Compiler for C++ supports arguments -fno-threadsafe-statics: YES 
Compiler for C++ supports arguments -fmerge-all-constants: YES 
Compiler for C++ supports arguments -Wcomma-subscript: YES 
Compiler for C++ supports arguments -Wextra-semi: YES 
Compiler for C++ supports arguments -Wmismatched-tags: YES 
Compiler for C++ supports arguments -Woverloaded-virtual: YES 
Compiler for C++ supports arguments -Wsign-promo: YES 
Compiler for C++ supports arguments -Wsuggest-override: YES 
Compiler for C++ supports arguments -Wvolatile: YES 
Compiler for C++ supports arguments -Wvirtual-inheritance: YES 
Compiler for C++ supports arguments -Wno-missing-field-initializers: YES 
Compiler for C++ supports arguments -Wno-non-virtual-dtor: YES 
Compiler for C++ supports arguments -Wcomma: NO 
Compiler for C++ supports arguments -Wheader-hygiene: NO 
Compiler for C++ supports arguments -Winconsistent-missing-destructor-override: NO 
Compiler for C supports arguments -ffast-math: YES 
Compiler for C supports arguments -ftree-vectorize: YES 
Compiler for C supports arguments -Wcast-qual: YES 
Compiler for C supports arguments -Wdouble-promotion: YES 
Compiler for C supports arguments -Wmissing-declarations: YES 
Compiler for C supports arguments -Wshadow: YES 
Compiler for C supports arguments -Wunused: YES 
Compiler for C supports arguments -Wvla: YES 
Compiler for C supports arguments -Wwrite-strings: YES 
Compiler for C supports arguments -Wunreachable-code-aggressive: NO 
Compiler for C supports arguments -Wused-but-marked-unused: NO 
Compiler for C supports arguments -Wno-stringop-overflow: YES 
Compiler for C supports arguments -Wno-nan-infinity-disabled: NO 
Compiler for C supports arguments -Wmissing-prototypes: YES 
Compiler for C supports arguments -Wstrict-prototypes: YES 
Compiler for C++ supports link arguments -Wl,-z,relro: YES 
Compiler for C++ supports link arguments -Wl,-z,now: YES 
Compiler for C++ supports link arguments -Wl,--gc-sections: YES 
Checking for function "getpwnam_r" : YES 
Checking for function "initgroups" : YES 
Checking for function "fnmatch" : YES 
Checking for function "strndup" : YES 
Checking for function "strcasestr" : YES 
Checking for function "syslog" : YES 
Found pkg-config: YES (/nix/store/h5khrpnjj3fb182sc32fx1z75w0lhksy-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency fmt found: YES [36m10.2.1
Run-time dependency icu-i18n found: YES [36m76.1
Run-time dependency icu-uc found: YES [36m76.1
Run-time dependency liburing found: YES [36m2.10
Configuring Features.h using configuration
Has header "linux/openat2.h" : YES 
Configuring Features.h using configuration
Run-time dependency threads found: YES
Checking for function "pthread_setname_np" with dependency threads: YES 
Header "sys/socket.h" has symbol "struct ucred" : YES 
Header "sys/socket.h" has symbol "SO_PEERCRED" : YES 
Checking for function "getpeereid" : NO 
Configuring Features.h using configuration
Run-time dependency samplerate found: YES [36m0.2.2
Run-time dependency soxr found: YES [36m0.1.3
Run-time dependency dbus-1 found: YES [36m1.14.10
Run-time dependency smbclient found: YES [36m0.8.0
Dependency zlib skipped: feature zlib disabled
Run-time dependency alsa found: YES [36m1.2.13
Dependency libchromaprint skipped: feature chromaprint disabled
Run-time dependency libcurl found: YES [36m8.14.1
Run-time dependency expat found: YES [36m2.7.1
Run-time dependency libavformat found: YES [36m61.7.100
Run-time dependency libavcodec found: YES [36m61.19.101
Run-time dependency libavutil found: YES [36m59.39.100
Run-time dependency libavfilter found: YES [36m10.4.100
Run-time dependency libnfs found: YES [36m5.0.2
Run-time dependency nlohmann_json found: YES [36m3.11.3
Run-time dependency libpcre2-8 found: YES [36m10.44
Run-time dependency libpipewire-0.3 found: YES [36m1.4.5
Run-time dependency libpulse found: YES [36m17.0
Library sndio skipped: feature sndio disabled
Run-time dependency sqlite3 found: YES [36m3.50.1
Run-time dependency libsystemd found: YES [36m257
Run-time dependency libupnp found: YES [36m1.14.18
Run-time dependency avahi-client found: YES [36m0.8
Run-time dependency id3tag found: YES [36m0.16.3
Run-time dependency libcdio_paranoia found: YES [36m10.2+2.0.2
Run-time dependency libmms found: YES [36m0.6.4
Configuring Features.h using configuration
Dependency libiso9660 skipped: feature iso9660 disabled
Library bz2 found: YES
Run-time dependency zziplib found: YES [36m0.13.79
Configuring Features.h using configuration
Run-time dependency ao found: YES [36m1.2.2
Run-time dependency jack found: YES [36m1.9.22
Header "jack/jack.h" has symbol "jack_set_info_function" : YES 
Run-time dependency shout found: YES [36m2.4.6
Configuring Features.h using configuration
Run-time dependency flac found: YES [36m1.5.0
Run-time dependency opus found: YES [36m1.5.2
Run-time dependency vorbis found: YES [36m1.3.7
Run-time dependency vorbisenc found: YES [36m1.3.7
Run-time dependency ogg found: YES [36m1.3.5
Dependency adplug skipped: feature adplug disabled
Run-time dependency fluidsynth found: YES [36m2.4.4
Run-time dependency audiofile found: YES [36m0.3.6
Library faad found: YES
Run-time dependency libgme found: YES [36m0.6.3
Library mad found: YES
Run-time dependency libmikmod found: YES [36m3.3.13
Dependency libmodplug skipped: feature modplug disabled
Dependency libopenmpt skipped: feature openmpt disabled
Library mpcdec skipped: feature mpcdec disabled
Run-time dependency libmpg123 found: YES [36m1.32.10
Dependency sndfile skipped: feature sndfile disabled
Dependency wavpack skipped: feature wavpack disabled
Dependency wildmidi skipped: feature wildmidi disabled
Library WildMidi skipped: feature wildmidi disabled
Dependency libsidplayfp skipped: feature sidplay disabled
Configuring Features.h using configuration
Library mp3lame found: YES
Dependency twolame skipped: feature twolame disabled
Dependency shine skipped: feature shine disabled
Configuring Features.h using configuration
Configuring Features.h using configuration
Run-time dependency libmpdclient found: YES [36m2.22
Configuring config.h using configuration
Configuring mpd.socket using configuration
Configuring mpd.service using configuration
Run-time dependency systemd found: YES [36m257
Configuring mpd.socket using configuration
Configuring mpd.service using configuration
Program sphinx-build found: YES (/nix/store/1cznzcmxp8185gqqq6lz7qzxjgg7ypd3-python3.13-sphinx-8.2.3/bin/sphinx-build)
Run-time dependency GTest found: YES [36m1.16.0
Program bzip2 found: YES (/nix/store/ykdv4id6893gmkqwdmbimq237c1xqvq7-bzip2-1.0.8-bin/bin/bzip2)
Program test_archive_bzip2.sh found: YES (/build/source/test/test_archive_bzip2.sh)
Program zip found: YES (/nix/store/a6yg470k2x5s9jzjv1n9hmb7kgn8c9l9-zip-3.0/bin/zip)
Program test_archive_zzip.sh found: YES (/build/source/test/test_archive_zzip.sh)
Build targets in project: 128

mpd [36m0.24.4

  User defined options
    alsa                   : enabled
    ao                     : enabled
    audiofile              : enabled
    auto_features          : disabled
    bindir                 : /nix/store/rk6mnxkjw8yv918bj0lhjnzdvgmvvl1i-mpd-0.24.4/bin
    buildtype              : plain
    bzip2                  : enabled
    cdio_paranoia          : enabled
    curl                   : enabled
    dbus                   : enabled
    documentation          : enabled
    expat                  : enabled
    faad                   : enabled
    ffmpeg                 : enabled
    flac                   : enabled
    fluidsynth             : enabled
    gme                    : enabled
    html_manual            : true
    icu                    : enabled
    id3tag                 : enabled
    includedir             : /nix/store/rk6mnxkjw8yv918bj0lhjnzdvgmvvl1i-mpd-0.24.4/include
    infodir                : /nix/store/rk6mnxkjw8yv918bj0lhjnzdvgmvvl1i-mpd-0.24.4/share/info
    io_uring               : enabled
    jack                   : enabled
    lame                   : enabled
    libdir                 : /nix/store/rk6mnxkjw8yv918bj0lhjnzdvgmvvl1i-mpd-0.24.4/lib
    libexecdir             : /nix/store/rk6mnxkjw8yv918bj0lhjnzdvgmvvl1i-mpd-0.24.4/libexec
    libmpdclient           : enabled
    libsamplerate          : enabled
    localedir              : /nix/store/rk6mnxkjw8yv918bj0lhjnzdvgmvvl1i-mpd-0.24.4/share/locale
    mad                    : enabled
    mandir                 : /nix/store/vgd66f1dni49n24sriffkzg4pk9mas2d-mpd-0.24.4-man/share/man
    manpages               : true
    mikmod                 : enabled
    mms                    : enabled
    mpg123                 : enabled
    nfs                    : enabled
    nlohmann_json          : enabled
    opus                   : enabled
    pcre                   : enabled
    pipewire               : enabled
    prefix                 : /nix/store/rk6mnxkjw8yv918bj0lhjnzdvgmvvl1i-mpd-0.24.4
    pulse                  : enabled
    qobuz                  : enabled
    sbindir                : /nix/store/rk6mnxkjw8yv918bj0lhjnzdvgmvvl1i-mpd-0.24.4/sbin
    shout                  : enabled
    smbclient              : enabled
    soxr                   : enabled
    sqlite                 : enabled
    syslog                 : enabled
    systemd                : enabled
    systemd_system_unit_dir: etc/systemd/system
    test                   : true
    udisks                 : enabled
    vorbis                 : enabled
    vorbisenc              : enabled
    webdav                 : enabled
    wrap_mode              : nodownload
    zeroconf               : avahi
    zzip                   : enabled

Found ninja-1.12.1 at /nix/store/1492q00cm64n0hs5966s8cqj6j0x5nxg-ninja-1.12.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12
[1/854] Generating GitVersion.cxx with a custom command
[2/854] Compiling C++ object src/tag/GenParseName.p/Names.cxx.o
[3/854] Compiling C++ object src/util/libutil.a.p/Exception.cxx.o
[4/854] Compiling C++ object src/util/libutil.a.p/TruncateString.cxx.o
[5/854] Compiling C++ object src/tag/GenParseName.p/GenParseName.cxx.o
[6/854] Compiling C++ object src/util/libutil.a.p/UTF8.cxx.o
[7/854] Linking target src/tag/GenParseName
[8/854] Generating src/tag/RunGenParseName with a custom command
[9/854] Compiling C++ object src/util/libutil.a.p/StringCompare.cxx.o
[10/854] Compiling C++ object src/util/libutil.a.p/MimeType.cxx.o
[11/854] Compiling C++ object src/util/libutil.a.p/StringUtil.cxx.o
[12/854] Compiling C++ object src/util/libutil.a.p/WStringCompare.cxx.o
[13/854] Compiling C++ object src/util/libutil.a.p/StringStrip.cxx.o
[14/854] Compiling C++ object src/lib/fmt/libfmt.a.p/SystemError.cxx.o
[15/854] Compiling C++ object src/lib/fmt/libfmt.a.p/RuntimeError.cxx.o
[16/854] Compiling C++ object src/lib/fmt/libfmt.a.p/SocketAddressFormatter.cxx.o
[17/854] Compiling C++ object src/util/libutil.a.p/UriExtract.cxx.o
[18/854] Compiling C++ object src/util/libutil.a.p/Tokenizer.cxx.o
[19/854] Compiling C++ object src/util/libutil.a.p/HugeAllocator.cxx.o
[20/854] Compiling C++ object src/util/libutil.a.p/PrintException.cxx.o
[21/854] Compiling C++ object liblog.a.p/src_Log.cxx.o
[22/854] Compiling C++ object src/util/libutil.a.p/BitReverse.cxx.o
[23/854] Compiling C++ object src/util/libutil.a.p/ByteReverse.cxx.o
[24/854] Compiling C++ object src/util/libutil.a.p/UriUtil.cxx.o
[25/854] Compiling C object src/util/libutil.a.p/format.c.o
[26/854] Compiling C++ object src/util/libutil.a.p/UriRelative.cxx.o
[27/854] Compiling C++ object src/util/libutil.a.p/SplitString.cxx.o
[28/854] Compiling C++ object src/time/libtime.a.p/Zone.cxx.o
[29/854] Compiling C++ object src/lib/fmt/libfmt.a.p/ExceptionFormatter.cxx.o
[30/854] Compiling C++ object src/util/libutil.a.p/UriQueryParser.cxx.o
[31/854] Compiling C++ object src/util/libutil.a.p/PeakBuffer.cxx.o
[32/854] Compiling C++ object src/util/libutil.a.p/LazyRandomEngine.cxx.o
[33/854] Compiling C++ object src/util/libutil.a.p/SparseBuffer.cxx.o
[34/854] Compiling C++ object src/lib/icu/libicu.a.p/Compare.cxx.o
[35/854] Compiling C++ object src/cmdline/libcmdline.a.p/OptionParser.cxx.o
[36/854] Compiling C++ object src/lib/icu/libicu.a.p/Canonicalize.cxx.o
[37/854] Compiling C++ object src/lib/icu/libicu.a.p/Init.cxx.o
[38/854] Compiling C++ object src/fs/libfs.a.p/Domain.cxx.o
[39/854] Compiling C++ object src/lib/icu/libicu.a.p/Collate.cxx.o
[40/854] Compiling C++ object src/time/libtime.a.p/ISO8601.cxx.o
[41/854] Compiling C++ object src/lib/icu/libicu.a.p/Normalize.cxx.o
[42/854] Compiling C++ object src/time/libtime.a.p/Math.cxx.o
[43/854] Compiling C++ object src/util/libutil.a.p/Serial.cxx.o
[44/854] Compiling C++ object src/lib/icu/libicu.a.p/Util.cxx.o
[45/854] Compiling C++ object src/time/libtime.a.p/Convert.cxx.o
[46/854] Compiling C++ object src/lib/icu/libicu.a.p/FoldCase.cxx.o
[47/854] Compiling C++ object src/lib/icu/libicu.a.p/Converter.cxx.o
[48/854] Compiling C++ object src/fs/libfs.a.p/Glob.cxx.o
[49/854] Compiling C++ object src/fs/libfs.a.p/Traits.cxx.o
[50/854] Compiling C++ object src/fs/libfs.a.p/Path.cxx.o
[51/854] Compiling C++ object src/lib/icu/libicu.a.p/Transliterator.cxx.o
[52/854] Compiling C++ object src/fs/libfs.a.p/AllocatedPath.cxx.o
[53/854] Compiling C++ object src/fs/libfs.a.p/NarrowPath.cxx.o
[54/854] Compiling C++ object src/fs/libfs.a.p/Path2.cxx.o
[55/854] Compiling C++ object liblog.a.p/src_LogBackend.cxx.o
[56/854] Compiling C++ object src/fs/libfs.a.p/Charset.cxx.o
[57/854] Compiling C++ object src/io/libio.a.p/PeekReader.cxx.o
[58/854] Compiling C++ object src/io/libio.a.p/Reader.cxx.o
[59/854] Compiling C++ object src/fs/libfs.a.p/Config.cxx.o
[60/854] Compiling C++ object src/io/libio.a.p/FileDescriptor.cxx.o
[61/854] Compiling C++ object src/fs/libfs.a.p/List.cxx.o
[62/854] Compiling C++ object src/io/libio.a.p/Open.cxx.o
[63/854] Compiling C++ object src/io/libio.a.p/BufferedReader.cxx.o
[64/854] Compiling C++ object src/io/uring/liburing.a.p/Ring.cxx.o
FAILED: src/io/uring/liburing.a.p/Ring.cxx.o 
g++ -Isrc/io/uring/liburing.a.p -Isrc/io/uring -I../src/io/uring -Isrc -I../src -I. -I.. -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Wpedantic -std=c++20 -ffast-math -ftree-vectorize -Wcast-qual -Wdouble-promotion -Wmissing-declarations -Wshadow -Wunused -Wvla -Wwrite-strings -Wno-stringop-overflow -fno-threadsafe-statics -fmerge-all-constants -Wcomma-subscript -Wextra-semi -Wmismatched-tags -Woverloaded-virtual -Wsign-promo -Wsuggest-override -Wvolatile -Wvirtual-inheritance -Wno-missing-field-initializers -Wno-non-virtual-dtor -fvisibility=hidden -ffunction-sections -fdata-sections -D_GNU_SOURCE -fPIC -MD -MQ src/io/uring/liburing.a.p/Ring.cxx.o -MF src/io/uring/liburing.a.p/Ring.cxx.o.d -o src/io/uring/liburing.a.p/Ring.cxx.o -c ../src/io/uring/Ring.cxx
In file included from ../src/io/uring/Ring.hxx:9,
                 from ../src/io/uring/Ring.cxx:5:
../src/io/uring/Ring.hxx: In member function 'unsigned int Uring::Ring::ForEachCompletion(io_uring_cqe*, auto:1)':
../src/io/uring/Ring.hxx:139:46: error: 'struct io_uring_cqe_iter' has no member named 'dummy'
  139 |                 io_uring_for_each_cqe(&ring, dummy, cqe) {
      |                                              ^~~~~
[65/854] Compiling C++ object src/io/uring/liburing.a.p/Queue.cxx.o
FAILED: src/io/uring/liburing.a.p/Queue.cxx.o 
g++ -Isrc/io/uring/liburing.a.p -Isrc/io/uring -I../src/io/uring -Isrc -I../src -I. -I.. -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Wpedantic -std=c++20 -ffast-math -ftree-vectorize -Wcast-qual -Wdouble-promotion -Wmissing-declarations -Wshadow -Wunused -Wvla -Wwrite-strings -Wno-stringop-overflow -fno-threadsafe-statics -fmerge-all-constants -Wcomma-subscript -Wextra-semi -Wmismatched-tags -Woverloaded-virtual -Wsign-promo -Wsuggest-override -Wvolatile -Wvirtual-inheritance -Wno-missing-field-initializers -Wno-non-virtual-dtor -fvisibility=hidden -ffunction-sections -fdata-sections -D_GNU_SOURCE -fPIC -MD -MQ src/io/uring/liburing.a.p/Queue.cxx.o -MF src/io/uring/liburing.a.p/Queue.cxx.o.d -o src/io/uring/liburing.a.p/Queue.cxx.o -c ../src/io/uring/Queue.cxx
In file included from ../src/io/uring/Ring.hxx:9,
                 from ../src/io/uring/Queue.hxx:7,
                 from ../src/io/uring/Queue.cxx:5:
../src/io/uring/Ring.hxx: In member function 'unsigned int Uring::Ring::ForEachCompletion(io_uring_cqe*, auto:1)':
../src/io/uring/Ring.hxx:139:46: error: 'struct io_uring_cqe_iter' has no member named 'dummy'
  139 |                 io_uring_for_each_cqe(&ring, dummy, cqe) {
      |                                              ^~~~~
[66/854] Compiling C++ object src/fs/libfs.a.p/LookupFile.cxx.o
[67/854] Compiling C++ object src/fs/libfs.a.p/FileSystem.cxx.o
[68/854] Compiling C++ object src/io/uring/liburing.a.p/Close.cxx.o
FAILED: src/io/uring/liburing.a.p/Close.cxx.o 
g++ -Isrc/io/uring/liburing.a.p -Isrc/io/uring -I../src/io/uring -Isrc -I../src -I. -I.. -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Wpedantic -std=c++20 -ffast-math -ftree-vectorize -Wcast-qual -Wdouble-promotion -Wmissing-declarations -Wshadow -Wunused -Wvla -Wwrite-strings -Wno-stringop-overflow -fno-threadsafe-statics -fmerge-all-constants -Wcomma-subscript -Wextra-semi -Wmismatched-tags -Woverloaded-virtual -Wsign-promo -Wsuggest-override -Wvolatile -Wvirtual-inheritance -Wno-missing-field-initializers -Wno-non-virtual-dtor -fvisibility=hidden -ffunction-sections -fdata-sections -D_GNU_SOURCE -fPIC -MD -MQ src/io/uring/liburing.a.p/Close.cxx.o -MF src/io/uring/liburing.a.p/Close.cxx.o.d -o src/io/uring/liburing.a.p/Close.cxx.o -c ../src/io/uring/Close.cxx
In file included from ../src/io/uring/Ring.hxx:9,
                 from ../src/io/uring/Queue.hxx:7,
                 from ../src/io/uring/Close.cxx:6:
../src/io/uring/Ring.hxx: In member function 'unsigned int Uring::Ring::ForEachCompletion(io_uring_cqe*, auto:1)':
../src/io/uring/Ring.hxx:139:46: error: 'struct io_uring_cqe_iter' has no member named 'dummy'
  139 |                 io_uring_for_each_cqe(&ring, dummy, cqe) {
      |                                              ^~~~~
[69/854] Compiling C++ object src/io/uring/liburing.a.p/Operation.cxx.o
[70/854] Compiling C++ object src/io/uring/liburing.a.p/ReadOperation.cxx.o
FAILED: src/io/uring/liburing.a.p/ReadOperation.cxx.o 
g++ -Isrc/io/uring/liburing.a.p -Isrc/io/uring -I../src/io/uring -Isrc -I../src -I. -I.. -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Wpedantic -std=c++20 -ffast-math -ftree-vectorize -Wcast-qual -Wdouble-promotion -Wmissing-declarations -Wshadow -Wunused -Wvla -Wwrite-strings -Wno-stringop-overflow -fno-threadsafe-statics -fmerge-all-constants -Wcomma-subscript -Wextra-semi -Wmismatched-tags -Woverloaded-virtual -Wsign-promo -Wsuggest-override -Wvolatile -Wvirtual-inheritance -Wno-missing-field-initializers -Wno-non-virtual-dtor -fvisibility=hidden -ffunction-sections -fdata-sections -D_GNU_SOURCE -fPIC -MD -MQ src/io/uring/liburing.a.p/ReadOperation.cxx.o -MF src/io/uring/liburing.a.p/ReadOperation.cxx.o.d -o src/io/uring/liburing.a.p/ReadOperation.cxx.o -c ../src/io/uring/ReadOperation.cxx
In file included from ../src/io/uring/Ring.hxx:9,
                 from ../src/io/uring/Queue.hxx:7,
                 from ../src/io/uring/ReadOperation.cxx:5:
../src/io/uring/Ring.hxx: In member function 'unsigned int Uring::Ring::ForEachCompletion(io_uring_cqe*, auto:6)':
../src/io/uring/Ring.hxx:139:46: error: 'struct io_uring_cqe_iter' has no member named 'dummy'
  139 |                 io_uring_for_each_cqe(&ring, dummy, cqe) {
      |                                              ^~~~~
[71/854] Compiling C++ object src/fs/libfs.a.p/DirectoryReader.cxx.o
[72/854] Compiling C++ object src/fs/libfs.a.p/FileInfo.cxx.o
[73/854] Compiling C++ object src/io/libio.a.p/BufferedOutputStream.cxx.o
[74/854] Compiling C++ object src/io/libio_fs.a.p/FileReader.cxx.o
[75/854] Compiling C++ object src/io/libio_fs.a.p/FileOutputStream.cxx.o
ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/gxgysfzh4gcbf2970z7p5ddkkws0xwzm-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11pre814387.ec4c48ddcd57`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/nairou/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/nairou/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/nairou/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nairou/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/6sngsh84kpc5jrczrnliyj0jj6nzz609-lix-2.92.0/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/gxgysfzh4gcbf2970z7p5ddkkws0xwzm-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418728
