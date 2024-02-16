From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: steam-run
Date: Fri, 16 Feb 2024 08:24:08 +0000
Message-ID: <289232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289232
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build '<nixpkgs>' -A steam-run -o /tmp/result --show-trace `

### Build log
```
 nix-build '<nixpkgs>' -A steam-run -o /tmp/result --show-trace 
these 27 derivations will be built:
  /nix/store/mcmh3vqqnxf8vwl2x5m04f6y1xalp70v-qtbase-5.15.12.drv
  /nix/store/xy6my7sx5xcgn575kmfa8i33jn21qvyj-qmake-hook.drv
  /nix/store/lpin31svxbpsfxkbw5siy1fmjmicsqjq-qttools-5.15.12.drv
  /nix/store/chbvd2hhcnlfhqp9v7ph3pnn1r9swvg3-qttranslations-5.15.12.drv
  /nix/store/clnzyabhy6ifn9d7aj0k1sjfqlyivpsz-qtbase-5.15.12.drv
  /nix/store/0smcxq91qfyh2kpcsdbi4m0d1pd8kb3c-qmake-hook.drv
  /nix/store/xmz8iqj2z53d0axhhl7ai5r2glpjjgnl-qtsvg-5.15.12.drv
  /nix/store/3wxvz63wc84m9hcakjik9svvirrk51rn-qtdeclarative-5.15.12.drv
  /nix/store/2yr226wfwbqab3zxf5p5h68y0nq8gcdv-qtquickcontrols-5.15.12.drv
  /nix/store/ph8bd8qq9ibbwrki13ajakgnqgjw3yx2-qtwayland-5.15.12.drv
  /nix/store/pdq2cidxw865crqwpvivwcv9aan6dqg3-wrap-qt5-apps-hook.drv
  /nix/store/509d3lp39wn1qiypmx3f4fkjfwya3aw7-qtwebchannel-5.15.12.drv
  /nix/store/zing2w92kg2qgcyxp4z8d4ysbgdiwvij-python3.11-PyQt5-5.15.9.drv
  /nix/store/sjgjsnw3w7w88ynqh1cmmvp00aghaxrn-python3-3.11.6-env.drv
  /nix/store/1qvap93g8gwa4j3nbzlc159bc3f06zvp-ffado-2.4.7.drv
  /nix/store/0w12br1hwxlb0ksy284wcvlibrnb9dfb-pipewire-git.drv
  /nix/store/kqpgy5w70rx1jl1yzvibddzqnf34s704-SDL2-2.28.4.drv
  /nix/store/16cchx7ailwv74cv4i4x6hkvgwjf0pwc-SDL2_ttf-2.20.2.drv
  /nix/store/kf87fi0d783bgw927azvydvlzpipr6p1-smpeg2-unstable-2022-05-26.drv
  /nix/store/7f8j36a18chn75v5257ckd0y17p8ap52-SDL2_mixer-2.6.3.drv
  /nix/store/8kygizwhcifxqg9wgkajyaigs7q3aglm-openal-soft-1.23.1.drv
  /nix/store/jb6116r98rgyr5cgam440dc6pf2wsnbw-SDL2_image-2.6.3.drv
  /nix/store/jy3vv4xjzx8mpsa6n23kqdp83v86n45w-ffmpeg-6.0.drv
  /nix/store/88xf95s9mw2fb7cgi7vj9ycqkip9f39g-steam-run-usr-multi.drv
  /nix/store/qnzqlqb6qdm3rx97jlm3q2hdc3rzwr0s-steam-run-fhs.drv
  /nix/store/593nf4rpx5qdmnvnm9xz1qdmdgim8r7f-steam-run-bwrap.drv
  /nix/store/qcf2kb9zpaj6qzqxx507xp4lcnzgyfjl-steam-run.drv
building '/nix/store/mcmh3vqqnxf8vwl2x5m04f6y1xalp70v-qtbase-5.15.12.drv'...
......
......
g++ -c -o qstringlist.o   -std=c++11 -ffunction-sections -fdata-sections -O2 -g  -I/build/qtbase-8907ded/qmake -I/build/qtbase-8907ded/qmake/library -I/build/qtbase-8907ded/qmake/generators -I/build/qtbase-8907ded/src/3rdparty/tinycbor/src -I/build/qtbase-8907ded/qmake/generators/unix -I/build/qtbase-8907ded/qmake/generators/win32 -I/build/qtbase-8907ded/qmake/generators/mac -I/build/qtbase-8907ded/include -I/build/qtbase-8907ded/include/QtCore -I/build/qtbase-8907ded/include/QtCore/5.15.12 -I/build/qtbase-8907ded/include/QtCore/5.15.12/QtCore -I../src/corelib/global -I/build/qtbase-8907ded/mkspecs/linux-g++ -DQT_VERSION_STR=\"5.15.12\" -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=15 -DQT_VERSION_PATCH=12 -DQT_BUILD_QMAKE -DQT_BOOTSTRAPPED -DPROEVALUATOR_FULL -DQT_NO_FOREACH /build/qtbase-8907ded/src/corelib/text/qstringlist.cpp
g++ -c -o qversionnumber.o   -std=c++11 -ffunction-sections -fdata-sections -O2 -g  -I/build/qtbase-8907ded/qmake -I/build/qtbase-8907ded/qmake/library -I/build/qtbase-8907ded/qmake/generators -I/build/qtbase-8907ded/src/3rdparty/tinycbor/src -I/build/qtbase-8907ded/qmake/generators/unix -I/build/qtbase-8907ded/qmake/generators/win32 -I/build/qtbase-8907ded/qmake/generators/mac -I/build/qtbase-8907ded/include -I/build/qtbase-8907ded/include/QtCore -I/build/qtbase-8907ded/include/QtCore/5.15.12 -I/build/qtbase-8907ded/include/QtCore/5.15.12/QtCore -I../src/corelib/global -I/build/qtbase-8907ded/mkspecs/linux-g++ -DQT_VERSION_STR=\"5.15.12\" -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=15 -DQT_VERSION_PATCH=12 -DQT_BUILD_QMAKE -DQT_BOOTSTRAPPED -DPROEVALUATOR_FULL -DQT_NO_FOREACH /build/qtbase-8907ded/src/corelib/tools/qversionnumber.cpp
g++ -c -o qvsnprintf.o   -std=c++11 -ffunction-sections -fdata-sections -O2 -g  -I/build/qtbase-8907ded/qmake -I/build/qtbase-8907ded/qmake/library -I/build/qtbase-8907ded/qmake/generators -I/build/qtbase-8907ded/src/3rdparty/tinycbor/src -I/build/qtbase-8907ded/qmake/generators/unix -I/build/qtbase-8907ded/qmake/generators/win32 -I/build/qtbase-8907ded/qmake/generators/mac -I/build/qtbase-8907ded/include -I/build/qtbase-8907ded/include/QtCore -I/build/qtbase-8907ded/include/QtCore/5.15.12 -I/build/qtbase-8907ded/include/QtCore/5.15.12/QtCore -I../src/corelib/global -I/build/qtbase-8907ded/mkspecs/linux-g++ -DQT_VERSION_STR=\"5.15.12\" -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=15 -DQT_VERSION_PATCH=12 -DQT_BUILD_QMAKE -DQT_BOOTSTRAPPED -DPROEVALUATOR_FULL -DQT_NO_FOREACH /build/qtbase-8907ded/src/corelib/text/qvsnprintf.cpp
g++ -c -o qxmlstream.o   -std=c++11 -ffunction-sections -fdata-sections -O2 -g  -I/build/qtbase-8907ded/qmake -I/build/qtbase-8907ded/qmake/library -I/build/qtbase-8907ded/qmake/generators -I/build/qtbase-8907ded/src/3rdparty/tinycbor/src -I/build/qtbase-8907ded/qmake/generators/unix -I/build/qtbase-8907ded/qmake/generators/win32 -I/build/qtbase-8907ded/qmake/generators/mac -I/build/qtbase-8907ded/include -I/build/qtbase-8907ded/include/QtCore -I/build/qtbase-8907ded/include/QtCore/5.15.12 -I/build/qtbase-8907ded/include/QtCore/5.15.12/QtCore -I../src/corelib/global -I/build/qtbase-8907ded/mkspecs/linux-g++ -DQT_VERSION_STR=\"5.15.12\" -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=15 -DQT_VERSION_PATCH=12 -DQT_BUILD_QMAKE -DQT_BOOTSTRAPPED -DPROEVALUATOR_FULL -DQT_NO_FOREACH /build/qtbase-8907ded/src/corelib/serialization/qxmlstream.cpp
g++ -c -o qxmlutils.o   -std=c++11 -ffunction-sections -fdata-sections -O2 -g  -I/build/qtbase-8907ded/qmake -I/build/qtbase-8907ded/qmake/library -I/build/qtbase-8907ded/qmake/generators -I/build/qtbase-8907ded/src/3rdparty/tinycbor/src -I/build/qtbase-8907ded/qmake/generators/unix -I/build/qtbase-8907ded/qmake/generators/win32 -I/build/qtbase-8907ded/qmake/generators/mac -I/build/qtbase-8907ded/include -I/build/qtbase-8907ded/include/QtCore -I/build/qtbase-8907ded/include/QtCore/5.15.12 -I/build/qtbase-8907ded/include/QtCore/5.15.12/QtCore -I../src/corelib/global -I/build/qtbase-8907ded/mkspecs/linux-g++ -DQT_VERSION_STR=\"5.15.12\" -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=15 -DQT_VERSION_PATCH=12 -DQT_BUILD_QMAKE -DQT_BOOTSTRAPPED -DPROEVALUATOR_FULL -DQT_NO_FOREACH /build/qtbase-8907ded/src/corelib/serialization/qxmlutils.cpp
g++ -c -o qcore_unix.o   -std=c++11 -ffunction-sections -fdata-sections -O2 -g  -I/build/qtbase-8907ded/qmake -I/build/qtbase-8907ded/qmake/library -I/build/qtbase-8907ded/qmake/generators -I/build/qtbase-8907ded/src/3rdparty/tinycbor/src -I/build/qtbase-8907ded/qmake/generators/unix -I/build/qtbase-8907ded/qmake/generators/win32 -I/build/qtbase-8907ded/qmake/generators/mac -I/build/qtbase-8907ded/include -I/build/qtbase-8907ded/include/QtCore -I/build/qtbase-8907ded/include/QtCore/5.15.12 -I/build/qtbase-8907ded/include/QtCore/5.15.12/QtCore -I../src/corelib/global -I/build/qtbase-8907ded/mkspecs/linux-g++ -DQT_VERSION_STR=\"5.15.12\" -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=15 -DQT_VERSION_PATCH=12 -DQT_BUILD_QMAKE -DQT_BOOTSTRAPPED -DPROEVALUATOR_FULL -DQT_NO_FOREACH /build/qtbase-8907ded/src/corelib/kernel/qcore_unix.cpp
g++ -c -o qfilesystemengine_unix.o   -std=c++11 -ffunction-sections -fdata-sections -O2 -g  -I/build/qtbase-8907ded/qmake -I/build/qtbase-8907ded/qmake/library -I/build/qtbase-8907ded/qmake/generators -I/build/qtbase-8907ded/src/3rdparty/tinycbor/src -I/build/qtbase-8907ded/qmake/generators/unix -I/build/qtbase-8907ded/qmake/generators/win32 -I/build/qtbase-8907ded/qmake/generators/mac -I/build/qtbase-8907ded/include -I/build/qtbase-8907ded/include/QtCore -I/build/qtbase-8907ded/include/QtCore/5.15.12 -I/build/qtbase-8907ded/include/QtCore/5.15.12/QtCore -I../src/corelib/global -I/build/qtbase-8907ded/mkspecs/linux-g++ -DQT_VERSION_STR=\"5.15.12\" -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=15 -DQT_VERSION_PATCH=12 -DQT_BUILD_QMAKE -DQT_BOOTSTRAPPED -DPROEVALUATOR_FULL -DQT_NO_FOREACH /build/qtbase-8907ded/src/corelib/io/qfilesystemengine_unix.cpp
g++ -c -o qfilesystemiterator_unix.o   -std=c++11 -ffunction-sections -fdata-sections -O2 -g  -I/build/qtbase-8907ded/qmake -I/build/qtbase-8907ded/qmake/library -I/build/qtbase-8907ded/qmake/generators -I/build/qtbase-8907ded/src/3rdparty/tinycbor/src -I/build/qtbase-8907ded/qmake/generators/unix -I/build/qtbase-8907ded/qmake/generators/win32 -I/build/qtbase-8907ded/qmake/generators/mac -I/build/qtbase-8907ded/include -I/build/qtbase-8907ded/include/QtCore -I/build/qtbase-8907ded/include/QtCore/5.15.12 -I/build/qtbase-8907ded/include/QtCore/5.15.12/QtCore -I../src/corelib/global -I/build/qtbase-8907ded/mkspecs/linux-g++ -DQT_VERSION_STR=\"5.15.12\" -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=15 -DQT_VERSION_PATCH=12 -DQT_BUILD_QMAKE -DQT_BOOTSTRAPPED -DPROEVALUATOR_FULL -DQT_NO_FOREACH /build/qtbase-8907ded/src/corelib/io/qfilesystemiterator_unix.cpp
g++ -c -o qfsfileengine_unix.o   -std=c++11 -ffunction-sections -fdata-sections -O2 -g  -I/build/qtbase-8907ded/qmake -I/build/qtbase-8907ded/qmake/library -I/build/qtbase-8907ded/qmake/generators -I/build/qtbase-8907ded/src/3rdparty/tinycbor/src -I/build/qtbase-8907ded/qmake/generators/unix -I/build/qtbase-8907ded/qmake/generators/win32 -I/build/qtbase-8907ded/qmake/generators/mac -I/build/qtbase-8907ded/include -I/build/qtbase-8907ded/include/QtCore -I/build/qtbase-8907ded/include/QtCore/5.15.12 -I/build/qtbase-8907ded/include/QtCore/5.15.12/QtCore -I../src/corelib/global -I/build/qtbase-8907ded/mkspecs/linux-g++ -DQT_VERSION_STR=\"5.15.12\" -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=15 -DQT_VERSION_PATCH=12 -DQT_BUILD_QMAKE -DQT_BOOTSTRAPPED -DPROEVALUATOR_FULL -DQT_NO_FOREACH /build/qtbase-8907ded/src/corelib/io/qfsfileengine_unix.cpp
g++ -c -o qlocale_unix.o   -std=c++11 -ffunction-sections -fdata-sections -O2 -g  -I/build/qtbase-8907ded/qmake -I/build/qtbase-8907ded/qmake/library -I/build/qtbase-8907ded/qmake/generators -I/build/qtbase-8907ded/src/3rdparty/tinycbor/src -I/build/qtbase-8907ded/qmake/generators/unix -I/build/qtbase-8907ded/qmake/generators/win32 -I/build/qtbase-8907ded/qmake/generators/mac -I/build/qtbase-8907ded/include -I/build/qtbase-8907ded/include/QtCore -I/build/qtbase-8907ded/include/QtCore/5.15.12 -I/build/qtbase-8907ded/include/QtCore/5.15.12/QtCore -I../src/corelib/global -I/build/qtbase-8907ded/mkspecs/linux-g++ -DQT_VERSION_STR=\"5.15.12\" -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=15 -DQT_VERSION_PATCH=12 -DQT_BUILD_QMAKE -DQT_BOOTSTRAPPED -DPROEVALUATOR_FULL -DQT_NO_FOREACH /build/qtbase-8907ded/src/corelib/text/qlocale_unix.cpp
g++ -c -o qlibraryinfo.o   -std=c++11 -ffunction-sections -fdata-sections -O2 -g  -I/build/qtbase-8907ded/qmake -I/build/qtbase-8907ded/qmake/library -I/build/qtbase-8907ded/qmake/generators -I/build/qtbase-8907ded/src/3rdparty/tinycbor/src -I/build/qtbase-8907ded/qmake/generators/unix -I/build/qtbase-8907ded/qmake/generators/win32 -I/build/qtbase-8907ded/qmake/generators/mac -I/build/qtbase-8907ded/include -I/build/qtbase-8907ded/include/QtCore -I/build/qtbase-8907ded/include/QtCore/5.15.12 -I/build/qtbase-8907ded/include/QtCore/5.15.12/QtCore -I../src/corelib/global -I/build/qtbase-8907ded/mkspecs/linux-g++ -DQT_VERSION_STR=\"5.15.12\" -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=15 -DQT_VERSION_PATCH=12 -DQT_BUILD_QMAKE -DQT_BOOTSTRAPPED -DPROEVALUATOR_FULL -DQT_NO_FOREACH -DQT_BUILD_QMAKE_BOOTSTRAP /build/qtbase-8907ded/src/corelib/global/qlibraryinfo.cpp
g++ -o "../bin/qmake" main.o meta.o option.o project.o property.o ioutils.o proitems.o qmakebuiltins.o qmakeevaluator.o qmakeglobals.o qmakeparser.o qmakevfs.o pbuilder_pbx.o makefile.o makefiledeps.o metamakefile.o projectgenerator.o unixmake2.o unixmake.o mingw_make.o msbuild_objectmodel.o msvc_nmake.o msvc_objectmodel.o msvc_vcproj.o msvc_vcxproj.o winmakefile.o xmloutput.o qutfcodec.o qendian.o qglobal.o qlogging.o qmalloc.o qnumeric.o qoperatingsystemversion.o qrandom.o qabstractfileengine.o qbuffer.o qdatastream.o qdebug.o qdir.o qdiriterator.o qfile.o qfiledevice.o qfileinfo.o qfilesystemengine.o qfilesystementry.o qfsfileengine.o qfsfileengine_iterator.o qiodevice.o qsettings.o qtemporaryfile.o qtextstream.o qcborstreamwriter.o qcborvalue.o qjsoncbor.o qjsonarray.o qjsondocument.o qjsonobject.o qjsonparser.o qjsonvalue.o qmetatype.o qsystemerror.o qvariant.o quuid.o qarraydata.o qbitarray.o qbytearray.o qbytearraylist.o qbytearraymatcher.o qcalendar.o qgregoriancalendar.o qromancalendar.o qcryptographichash.o qdatetime.o qhash.o qlist.o qlocale.o qlocale_tools.o qmap.o qregexp.o qringbuffer.o qstringbuilder.o qstring.o qstringlist.o qversionnumber.o qvsnprintf.o qxmlstream.o qxmlutils.o qcore_unix.o qfilesystemengine_unix.o qfilesystemiterator_unix.o qfsfileengine_unix.o qlocale_unix.o  qlibraryinfo.o   -Wl,--gc-sections
Cannot read /build/qtbase-8907ded: file to open is a directory
Error processing project file: /build/qtbase-8907ded
error: builder for '/nix/store/mcmh3vqqnxf8vwl2x5m04f6y1xalp70v-qtbase-5.15.12.drv' failed with exit code 3;
       last 10 log lines:
       > g++ -c -o qxmlutils.o   -std=c++11 -ffunction-sections -fdata-sections -O2 -g  -I/build/qtbase-8907ded/qmake -I/build/qtbase-8907ded/qmake/library -I/build/qtbase-8907ded/qmake/generators -I/build/qtbase-8907ded/src/3rdparty/tinycbor/src -I/build/qtbase-8907ded/qmake/generators/unix -I/build/qtbase-8907ded/qmake/generators/win32 -I/build/qtbase-8907ded/qmake/generators/mac -I/build/qtbase-8907ded/include -I/build/qtbase-8907ded/include/QtCore -I/build/qtbase-8907ded/include/QtCore/5.15.12 -I/build/qtbase-8907ded/include/QtCore/5.15.12/QtCore -I../src/corelib/global -I/build/qtbase-8907ded/mkspecs/linux-g++ -DQT_VERSION_STR=\"5.15.12\" -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=15 -DQT_VERSION_PATCH=12 -DQT_BUILD_QMAKE -DQT_BOOTSTRAPPED -DPROEVALUATOR_FULL -DQT_NO_FOREACH /build/qtbase-8907ded/src/corelib/serialization/qxmlutils.cpp
       > g++ -c -o qcore_unix.o   -std=c++11 -ffunction-sections -fdata-sections -O2 -g  -I/build/qtbase-8907ded/qmake -I/build/qtbase-8907ded/qmake/library -I/build/qtbase-8907ded/qmake/generators -I/build/qtbase-8907ded/src/3rdparty/tinycbor/src -I/build/qtbase-8907ded/qmake/generators/unix -I/build/qtbase-8907ded/qmake/generators/win32 -I/build/qtbase-8907ded/qmake/generators/mac -I/build/qtbase-8907ded/include -I/build/qtbase-8907ded/include/QtCore -I/build/qtbase-8907ded/include/QtCore/5.15.12 -I/build/qtbase-8907ded/include/QtCore/5.15.12/QtCore -I../src/corelib/global -I/build/qtbase-8907ded/mkspecs/linux-g++ -DQT_VERSION_STR=\"5.15.12\" -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=15 -DQT_VERSION_PATCH=12 -DQT_BUILD_QMAKE -DQT_BOOTSTRAPPED -DPROEVALUATOR_FULL -DQT_NO_FOREACH /build/qtbase-8907ded/src/corelib/kernel/qcore_unix.cpp
       > g++ -c -o qfilesystemengine_unix.o   -std=c++11 -ffunction-sections -fdata-sections -O2 -g  -I/build/qtbase-8907ded/qmake -I/build/qtbase-8907ded/qmake/library -I/build/qtbase-8907ded/qmake/generators -I/build/qtbase-8907ded/src/3rdparty/tinycbor/src -I/build/qtbase-8907ded/qmake/generators/unix -I/build/qtbase-8907ded/qmake/generators/win32 -I/build/qtbase-8907ded/qmake/generators/mac -I/build/qtbase-8907ded/include -I/build/qtbase-8907ded/include/QtCore -I/build/qtbase-8907ded/include/QtCore/5.15.12 -I/build/qtbase-8907ded/include/QtCore/5.15.12/QtCore -I../src/corelib/global -I/build/qtbase-8907ded/mkspecs/linux-g++ -DQT_VERSION_STR=\"5.15.12\" -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=15 -DQT_VERSION_PATCH=12 -DQT_BUILD_QMAKE -DQT_BOOTSTRAPPED -DPROEVALUATOR_FULL -DQT_NO_FOREACH /build/qtbase-8907ded/src/corelib/io/qfilesystemengine_unix.cpp
       > g++ -c -o qfilesystemiterator_unix.o   -std=c++11 -ffunction-sections -fdata-sections -O2 -g  -I/build/qtbase-8907ded/qmake -I/build/qtbase-8907ded/qmake/library -I/build/qtbase-8907ded/qmake/generators -I/build/qtbase-8907ded/src/3rdparty/tinycbor/src -I/build/qtbase-8907ded/qmake/generators/unix -I/build/qtbase-8907ded/qmake/generators/win32 -I/build/qtbase-8907ded/qmake/generators/mac -I/build/qtbase-8907ded/include -I/build/qtbase-8907ded/include/QtCore -I/build/qtbase-8907ded/include/QtCore/5.15.12 -I/build/qtbase-8907ded/include/QtCore/5.15.12/QtCore -I../src/corelib/global -I/build/qtbase-8907ded/mkspecs/linux-g++ -DQT_VERSION_STR=\"5.15.12\" -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=15 -DQT_VERSION_PATCH=12 -DQT_BUILD_QMAKE -DQT_BOOTSTRAPPED -DPROEVALUATOR_FULL -DQT_NO_FOREACH /build/qtbase-8907ded/src/corelib/io/qfilesystemiterator_unix.cpp
       > g++ -c -o qfsfileengine_unix.o   -std=c++11 -ffunction-sections -fdata-sections -O2 -g  -I/build/qtbase-8907ded/qmake -I/build/qtbase-8907ded/qmake/library -I/build/qtbase-8907ded/qmake/generators -I/build/qtbase-8907ded/src/3rdparty/tinycbor/src -I/build/qtbase-8907ded/qmake/generators/unix -I/build/qtbase-8907ded/qmake/generators/win32 -I/build/qtbase-8907ded/qmake/generators/mac -I/build/qtbase-8907ded/include -I/build/qtbase-8907ded/include/QtCore -I/build/qtbase-8907ded/include/QtCore/5.15.12 -I/build/qtbase-8907ded/include/QtCore/5.15.12/QtCore -I../src/corelib/global -I/build/qtbase-8907ded/mkspecs/linux-g++ -DQT_VERSION_STR=\"5.15.12\" -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=15 -DQT_VERSION_PATCH=12 -DQT_BUILD_QMAKE -DQT_BOOTSTRAPPED -DPROEVALUATOR_FULL -DQT_NO_FOREACH /build/qtbase-8907ded/src/corelib/io/qfsfileengine_unix.cpp
       > g++ -c -o qlocale_unix.o   -std=c++11 -ffunction-sections -fdata-sections -O2 -g  -I/build/qtbase-8907ded/qmake -I/build/qtbase-8907ded/qmake/library -I/build/qtbase-8907ded/qmake/generators -I/build/qtbase-8907ded/src/3rdparty/tinycbor/src -I/build/qtbase-8907ded/qmake/generators/unix -I/build/qtbase-8907ded/qmake/generators/win32 -I/build/qtbase-8907ded/qmake/generators/mac -I/build/qtbase-8907ded/include -I/build/qtbase-8907ded/include/QtCore -I/build/qtbase-8907ded/include/QtCore/5.15.12 -I/build/qtbase-8907ded/include/QtCore/5.15.12/QtCore -I../src/corelib/global -I/build/qtbase-8907ded/mkspecs/linux-g++ -DQT_VERSION_STR=\"5.15.12\" -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=15 -DQT_VERSION_PATCH=12 -DQT_BUILD_QMAKE -DQT_BOOTSTRAPPED -DPROEVALUATOR_FULL -DQT_NO_FOREACH /build/qtbase-8907ded/src/corelib/text/qlocale_unix.cpp
       > g++ -c -o qlibraryinfo.o   -std=c++11 -ffunction-sections -fdata-sections -O2 -g  -I/build/qtbase-8907ded/qmake -I/build/qtbase-8907ded/qmake/library -I/build/qtbase-8907ded/qmake/generators -I/build/qtbase-8907ded/src/3rdparty/tinycbor/src -I/build/qtbase-8907ded/qmake/generators/unix -I/build/qtbase-8907ded/qmake/generators/win32 -I/build/qtbase-8907ded/qmake/generators/mac -I/build/qtbase-8907ded/include -I/build/qtbase-8907ded/include/QtCore -I/build/qtbase-8907ded/include/QtCore/5.15.12 -I/build/qtbase-8907ded/include/QtCore/5.15.12/QtCore -I../src/corelib/global -I/build/qtbase-8907ded/mkspecs/linux-g++ -DQT_VERSION_STR=\"5.15.12\" -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=15 -DQT_VERSION_PATCH=12 -DQT_BUILD_QMAKE -DQT_BOOTSTRAPPED -DPROEVALUATOR_FULL -DQT_NO_FOREACH -DQT_BUILD_QMAKE_BOOTSTRAP /build/qtbase-8907ded/src/corelib/global/qlibraryinfo.cpp
       > g++ -o "../bin/qmake" main.o meta.o option.o project.o property.o ioutils.o proitems.o qmakebuiltins.o qmakeevaluator.o qmakeglobals.o qmakeparser.o qmakevfs.o pbuilder_pbx.o makefile.o makefiledeps.o metamakefile.o projectgenerator.o unixmake2.o unixmake.o mingw_make.o msbuild_objectmodel.o msvc_nmake.o msvc_objectmodel.o msvc_vcproj.o msvc_vcxproj.o winmakefile.o xmloutput.o qutfcodec.o qendian.o qglobal.o qlogging.o qmalloc.o qnumeric.o qoperatingsystemversion.o qrandom.o qabstractfileengine.o qbuffer.o qdatastream.o qdebug.o qdir.o qdiriterator.o qfile.o qfiledevice.o qfileinfo.o qfilesystemengine.o qfilesystementry.o qfsfileengine.o qfsfileengine_iterator.o qiodevice.o qsettings.o qtemporaryfile.o qtextstream.o qcborstreamwriter.o qcborvalue.o qjsoncbor.o qjsonarray.o qjsondocument.o qjsonobject.o qjsonparser.o qjsonvalue.o qmetatype.o qsystemerror.o qvariant.o quuid.o qarraydata.o qbitarray.o qbytearray.o qbytearraylist.o qbytearraymatcher.o qcalendar.o qgregoriancalendar.o qromancalendar.o qcryptographichash.o qdatetime.o qhash.o qlist.o qlocale.o qlocale_tools.o qmap.o qregexp.o qringbuffer.o qstringbuilder.o qstring.o qstringlist.o qversionnumber.o qvsnprintf.o qxmlstream.o qxmlutils.o qcore_unix.o qfilesystemengine_unix.o qfilesystemiterator_unix.o qfsfileengine_unix.o qlocale_unix.o  qlibraryinfo.o   -Wl,--gc-sections
       > Cannot read /build/qtbase-8907ded: file to open is a directory
       > Error processing project file: /build/qtbase-8907ded
       For full logs, run 'nix log /nix/store/mcmh3vqqnxf8vwl2x5m04f6y1xalp70v-qtbase-5.15.12.drv'.
error: 1 dependencies of derivation '/nix/store/xy6my7sx5xcgn575kmfa8i33jn21qvyj-qmake-hook.drv' failed to build
error: 2 dependencies of derivation '/nix/store/lpin31svxbpsfxkbw5siy1fmjmicsqjq-qttools-5.15.12.drv' failed to build
error: 2 dependencies of derivation '/nix/store/chbvd2hhcnlfhqp9v7ph3pnn1r9swvg3-qttranslations-5.15.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/clnzyabhy6ifn9d7aj0k1sjfqlyivpsz-qtbase-5.15.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0smcxq91qfyh2kpcsdbi4m0d1pd8kb3c-qmake-hook.drv' failed to build
error: 2 dependencies of derivation '/nix/store/xmz8iqj2z53d0axhhl7ai5r2glpjjgnl-qtsvg-5.15.12.drv' failed to build
error: 3 dependencies of derivation '/nix/store/3wxvz63wc84m9hcakjik9svvirrk51rn-qtdeclarative-5.15.12.drv' failed to build
error: 2 dependencies of derivation '/nix/store/2yr226wfwbqab3zxf5p5h68y0nq8gcdv-qtquickcontrols-5.15.12.drv' failed to build
error: 3 dependencies of derivation '/nix/store/509d3lp39wn1qiypmx3f4fkjfwya3aw7-qtwebchannel-5.15.12.drv' failed to build
error: 5 dependencies of derivation '/nix/store/zing2w92kg2qgcyxp4z8d4ysbgdiwvij-python3.11-PyQt5-5.15.9.drv' failed to build
error: 3 dependencies of derivation '/nix/store/ph8bd8qq9ibbwrki13ajakgnqgjw3yx2-qtwayland-5.15.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sjgjsnw3w7w88ynqh1cmmvp00aghaxrn-python3-3.11.6-env.drv' failed to build
error: 2 dependencies of derivation '/nix/store/pdq2cidxw865crqwpvivwcv9aan6dqg3-wrap-qt5-apps-hook.drv' failed to build
error: 3 dependencies of derivation '/nix/store/1qvap93g8gwa4j3nbzlc159bc3f06zvp-ffado-2.4.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0w12br1hwxlb0ksy284wcvlibrnb9dfb-pipewire-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kqpgy5w70rx1jl1yzvibddzqnf34s704-SDL2-2.28.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8kygizwhcifxqg9wgkajyaigs7q3aglm-openal-soft-1.23.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jb6116r98rgyr5cgam440dc6pf2wsnbw-SDL2_image-2.6.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/16cchx7ailwv74cv4i4x6hkvgwjf0pwc-SDL2_ttf-2.20.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jy3vv4xjzx8mpsa6n23kqdp83v86n45w-ffmpeg-6.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kf87fi0d783bgw927azvydvlzpipr6p1-smpeg2-unstable-2022-05-26.drv' failed to build
error: 2 dependencies of derivation '/nix/store/7f8j36a18chn75v5257ckd0y17p8ap52-SDL2_mixer-2.6.3.drv' failed to build
error: 7 dependencies of derivation '/nix/store/88xf95s9mw2fb7cgi7vj9ycqkip9f39g-steam-run-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qnzqlqb6qdm3rx97jlm3q2hdc3rzwr0s-steam-run-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/593nf4rpx5qdmnvnm9xz1qdmdgim8r7f-steam-run-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qcf2kb9zpaj6qzqxx507xp4lcnzgyfjl-steam-run.drv' failed to build
```
### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.4, NixOS, 23.11 (Tapir), 23.11.4315.c68a9fc85c2c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"alien, android-nixpkgs, nixgl, nixos-23.11-small, nixpkgs1809-18.09-small, nixpkgs2003-20.03-small, nixpkgs2009-20.09-small, nixpkgs2105-21.05-small, nixpkgs2111-21.11-small, nixpkgs2205-22.05-small, nixpkgs2211-22.11-small, nixpkgs2305-23.05-small, nixpkgs2311-23.11-small, nixpkgsmaster, nixpkgsunstable, nur"`
 - channels(sss): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289232
