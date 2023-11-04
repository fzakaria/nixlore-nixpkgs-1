From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix FreeCAD with Python 3.11
Date: Sat, 04 Nov 2023 06:03:03 +0000
Message-ID: <263599.c1793354820@nixpkgs.nixlore.dev>
In-Reply-To: <263599@nixpkgs.nixlore.dev>
References: <263599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263599#issuecomment-1793354820
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 263599` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- tumpa
- tumpa.dist

  2 packages failed to build:

- cutter
- cutterPlugins.rz-ghidra

  17 packages built:

- freecad
- napari (python311Packages.napari)
- napari.dist (python311Packages.napari.dist)
- natron
- onionshare-gui
- onionshare-gui.dist
- patray
- patray.dist
- python311Packages.magicgui
- python311Packages.magicgui.dist
- python311Packages.napari-npe2
- python311Packages.napari-npe2.dist
- python311Packages.pyside2
- python311Packages.pyside2-tools
- python311Packages.shiboken2
- renderdoc
- sl1-to-photon

---

Log of the build failure for `cutter`
```
@nix { "action": "setPhase", "phase": "qmakePrePhase" }
qmakePrePhase
@nix { "action": "setPhase", "phase": "qtPreHook" }
qtPreHook
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/ml17n47hbbrc5cs3213xk6wkz7igxmk1-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/szk1xgjiknv8x7ywl9vhycv8y94nlpj6-cutter-2.3.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/szk1xgjiknv8x7ywl9vhycv8y94nlpj6-cutter-2.3.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/szk1xgjiknv8x7ywl9vhycv8y94nlpj6-cutter-2.3.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/szk1xgjiknv8x7ywl9vhycv8y94nlpj6-cutter-2.3.2/share/doc/Cutter -DCMAKE_INSTALL_INFODIR=/nix/store/szk1xgjiknv8x7ywl9vhycv8y94nlpj6-cutter-2.3.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/szk1xgjiknv8x7ywl9vhycv8y94nlpj6-cutter-2.3.2/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/szk1xgjiknv8x7ywl9vhycv8y94nlpj6-cutter-2.3.2/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/szk1xgjiknv8x7ywl9vhycv8y94nlpj6-cutter-2.3.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/szk1xgjiknv8x7ywl9vhycv8y94nlpj6-cutter-2.3.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/szk1xgjiknv8x7ywl9vhycv8y94nlpj6-cutter-2.3.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/szk1xgjiknv8x7ywl9vhycv8y94nlpj6-cutter-2.3.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/zlzz2z48s7ry0hkl55xiqp5a73b4mzrg-gcc-wrapper-12.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/zlzz2z48s7ry0hkl55xiqp5a73b4mzrg-gcc-wrapper-12.3.0/bin/ranlib -DCMAKE_AR=/nix/store/zlzz2z48s7ry0hkl55xiqp5a73b4mzrg-gcc-wrapper-12.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/szk1xgjiknv8x7ywl9vhycv8y94nlpj6-cutter-2.3.2 -DCUTTER_USE_BUNDLED_RIZIN=OFF -DCUTTER_ENABLE_PYTHON=ON -DCUTTER_ENABLE_PYTHON_BINDINGS=ON -DCUTTER_ENABLE_GRAPHVIZ=ON
-- The C compiler identification is GNU 12.3.0
-- The CXX compiler identification is GNU 12.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/zlzz2z48s7ry0hkl55xiqp5a73b4mzrg-gcc-wrapper-12.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/zlzz2z48s7ry0hkl55xiqp5a73b4mzrg-gcc-wrapper-12.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found PythonInterp: /nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/bin/python (found version "3.11.5")
-- Found PythonLibs: /nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/lib/libpython3.11.so (found suitable version "3.11.5", minimum required is "3.5")
-- Shiboken2Config: Using default python: .cpython-311-x86_64-linux-gnu
-- Found PythonInterp: /nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/bin/python (found suitable version "3.11.5", minimum required is "3")
-- Found PythonLibs: /nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/lib/libpython3.11.so (found suitable version "3.11.5", minimum required is "3")
-- SHIBOKEN_PYTHON_INCLUDE_DIRS computed to value: '/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/include/python3.11'
-- SHIBOKEN_PYTHON_LIBRARIES computed to value: ''
-- libshiboken built for Release
-- Target PySide2::pyside2 does not specify its IMPORTED_LOCATION! Trying to find it ourselves...
-- IMPORTED_LOCATION for PySide2::pyside2 found: /nix/store/x1q8l8nayfnqmcz5qcdk1h439axcdfz8-pyside2-5.15.11/lib/libpyside2.cpython-311-x86_64-linux-gnu.so
CMake Warning at CMakeLists.txt:145 (find_package):
  By not providing "FindKF5SyntaxHighlighting.cmake" in CMAKE_MODULE_PATH
  this project has asked CMake to find a package configuration file provided
  by "KF5SyntaxHighlighting", but CMake did not find one.

  Could not find a package configuration file provided by
  "KF5SyntaxHighlighting" with any of the following names:

    KF5SyntaxHighlightingConfig.cmake
    kf5syntaxhighlighting-config.cmake

  Add the installation prefix of "KF5SyntaxHighlighting" to CMAKE_PREFIX_PATH
  or set "KF5SyntaxHighlighting_DIR" to a directory containing one of the
  above files.  If "KF5SyntaxHighlighting" provides a separate development
  package or SDK, be sure it has been installed.


-- Found PkgConfig: /nix/store/ifr6srqgpvygd5vp14748d109ri31isv-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'libgvc'
--   Found libgvc, version 9.0.0
-- Found Graphviz: /nix/store/00kqi7d8qnh7vzllsn718pv8q46z728y-graphviz-9.0.0/include/graphviz
--
-- Building Cutter version 2.3.2
-- Options:
-- - Bundled rizin: OFF
-- - Python: ON
-- - Python Bindings: ON
-- - KSyntaxHighlighting: OFF (KSyntaxHighlighting not found)
-- - Graphviz: TRUE
-- - Downloads dependencies: OFF
-- - Enable Packaging: OFF
-- - Package Dependencies: OFF
-- - Package RzGhidra: OFF
-- - Package RzLibSwift: OFF
-- - Package RzLibYara: OFF
-- - Package RzSilhouette: OFF
-- - Package JSDec: OFF
-- - QT6: OFF
--
-- Configuring done (5.3s)
-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j8 SHELL=/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/bash
[  1%] Automatic MOC and UIC for target Cutter
[  1%] Generating translations/cutter_ar.qm
[  2%] Generating translations/cutter_ca.qm
[  2%] Generating translations/cutter_de.qm
[  3%] Generating translations/cutter_es.qm
[  4%] Generating translations/cutter_fr.qm
[  4%] Generating translations/cutter_fa.qm
Updating '/build/source/build/src/translations/cutter_ar.qm'...
Updating '/build/source/build/src/translations/cutter_es.qm'...
Updating '/build/source/build/src/translations/cutter_de.qm'...
    Generated 1484 translation(s) (1484 finished and 0 unfinished)
    Generated 1484 translation(s) (1484 finished and 0 unfinished)
    Generated 1484 translation(s) (1005 finished and 479 unfinished)
Updating '/build/source/build/src/translations/cutter_ca.qm'...
Updating '/build/source/build/src/translations/cutter_fr.qm'...
    Generated 1484 translation(s) (598 finished and 886 unfinished)
[  5%] Generating translations/cutter_hi.qm
[  5%] Generating translations/cutter_he.qm
Updating '/build/source/build/src/translations/cutter_fa.qm'...
    Generated 1484 translation(s) (1484 finished and 0 unfinished)
Removed plural forms as the target language has less forms.
If this sounds wrong, possibly the target language is not set or recognized.
    Generated 1484 translation(s) (1484 finished and 0 unfinished)
[  5%] Generating translations/cutter_it.qm
[  6%] Generating translations/cutter_ja.qm
[  6%] Generating translations/cutter_nl.qm
Updating '/build/source/build/src/translations/cutter_hi.qm'...
    Generated 1484 translation(s) (1483 finished and 1 unfinished)
Updating '/build/source/build/src/translations/cutter_he.qm'...
Removed plural forms as the target language has less forms.
If this sounds wrong, possibly the target language is not set or recognized.
    Generated 1484 translation(s) (90 finished and 1394 unfinished)
Updating '/build/source/build/src/translations/cutter_it.qm'...
    Generated 1484 translation(s) (1459 finished and 25 unfinished)
[  7%] Generating translations/cutter_pt.qm
[  8%] Generating translations/cutter_ru.qm
[  8%] Generating translations/cutter_ro.qm
Updating '/build/source/build/src/translations/cutter_ja.qm'...
[  8%] Generating translations/cutter_tr.qm
    Generated 1484 translation(s) (1484 finished and 0 unfinished)
Updating '/build/source/build/src/translations/cutter_nl.qm'...
Updating '/build/source/build/src/translations/cutter_pt.qm'...
    Generated 1484 translation(s) (855 finished and 629 unfinished)
[  9%] Generating translations/cutter_uk.qm
Updating '/build/source/build/src/translations/cutter_tr.qm'...
    Generated 1484 translation(s) (1484 finished and 0 unfinished)
Updating '/build/source/build/src/translations/cutter_ru.qm'...
Removed plural forms as the target language has less forms.
If this sounds wrong, possibly the target language is not set or recognized.
    Generated 1484 translation(s) (651 finished and 833 unfinished)
Removed plural forms as the target language has less forms.
If this sounds wrong, possibly the target language is not set or recognized.
    Generated 1484 translation(s) (1484 finished and 0 unfinished)
Updating '/build/source/build/src/translations/cutter_ro.qm'...
[ 10%] Generating translations/cutter_zh.qm
    Generated 1484 translation(s) (499 finished and 985 unfinished)
Updating '/build/source/build/src/translations/cutter_uk.qm'...
Removed plural forms as the target language has less forms.
If this sounds wrong, possibly the target language is not set or recognized.
    Generated 1484 translation(s) (1234 finished and 250 unfinished)
Updating '/build/source/build/src/translations/cutter_zh.qm'...
    Generated 1484 translation(s) (1482 finished and 2 unfinished)
[ 10%] Built target translations
[ 10%] Built target Cutter_autogen
[ 10%] Automatic RCC for themes/midnight/midnight.qrc
[ 10%] Automatic RCC for themes/native/native.qrc
[ 10%] Generating Python bindings with shiboken2
[ 11%] Automatic RCC for themes/qdarkstyle/dark.qrc
[ 12%] Automatic RCC for resources.qrc
[ 13%] Automatic RCC for themes/lightstyle/light.qrc
qt.shiboken: (bindings) Duplicate type entry: 'QMessageLogContext'
qt.shiboken: (bindings) Unable to locate Clang's built-in include directory (neither by checking the environment variables LLVM_INSTALL_DIR, CLANG_INSTALL_DIR  nor running llvm-config). This may lead to parse errors.
(bindings) clang_parseTranslationUnit2(0x0, cmd[144]=-I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/include -isystem/nix/store/9vzgjwxd7fqv30haynd17nhisa2n6j6q-libxml2-2.11.5-dev/include -isystem/nix/store/686lhcz4bwg3wk09pi1xxjgzbxv7ys5q-zlib-1.3-dev/include -isystem/nix/store/li4g8yjkgk1irp5h1nqir5qswf1nw4xb-libxslt-1.1.38-dev/include -isystem/nix/store/npgyxjszxhdd6lwhxxw3wpxq76qqspx6-openssl-3.0.11-dev/include -isystem/nix/store/i4lw8jz90bq2dswx6rwr189xjj94pvjh-sqlite-3.43.1-dev/include -isystem/nix/store/hxzw1lwd4rqs8x42lwnb1kcc07pw8lf2-harfbuzz-7.3.0-dev/include -isystem/nix/store/pj9gw73ldjrygzsxvcrsl6rywbpw5n8j-graphite2-1.3.14-dev/include -isystem/nix/store/yfaywdajl7wr612khypmds6rd69pgpdw-icu4c-73.2-dev/include -isystem/nix/store/vaxf262icz3xysvhnfj3csb595ia636y-libjpeg-turbo-2.1.5.1-dev/include -isystem/nix/store/5lywvpn9w0914caa3n1ib92xlahb0hvl-libpng-apng-1.6.40-dev/include -isystem/nix/store/nkqc2pf43w80146358dvwnjrq2l5k4f9-pcre2-10.42-dev/include -isystem/nix/store/wlnnj1r9vld4bd0v21n9ajwm34y042mc-dbus-1.14.10-dev/include -isystem/nix/store/4rrd2p4db74nf732nm98bhd47zqg5k2d-expat-2.5.0-dev/include -isystem/nix/store/9mfjj1p9xkx1dzpbd20jfd5xbj0l5gan-glib-2.76.4-dev/include -isystem/nix/store/hp2gy863515lcv0gv8773yj2364ipfiz-libffi-3.4.4-dev/include -isystem/nix/store/72xph8fn1a1w3ilszxdm0l9npimpa1sm-gettext-0.21.1/include -isystem/nix/store/q5hb3hc2sh0ddnygf5xc6df6qhnvq32g-glibc-iconv-2.38/include -isystem/nix/store/dwnkgpxy91j38si1rx95i6qrdhxp5hpd-systemd-254.3-dev/include -isystem/nix/store/0rxzqwi3a5kp206x2j64yy8n2qnkrc4c-fontconfig-2.14.2-dev/include -isystem/nix/store/kbbyb2xs80qwxdj2mrp3p1vq6a0g5fkn-freetype-2.13.2-dev/include -isystem/nix/store/y3nvalp6b8wyr4pw21q15h9w006vrxh9-bzip2-1.0.8-dev/include -isystem/nix/store/pac274s4q2znz5mha3102gw4zfg1f8s2-brotli-1.1.0-dev/include -isystem/nix/store/rf863vb01j35ki1jgvhdhjma0vixdajl-libdrm-2.4.116-dev/include -isystem/nix/store/3ggcnykapn5ks74b4f7470n79444fwyr-libX11-1.8.7-dev/include -isystem/nix/store/a8wxmz6hcvlpb44z3kf19mzcgak5zqlm-xorgproto-2023.2/include -isystem/nix/store/qy1mf9h5yr21h2rdw7makccivzlhi5cs-libxcb-1.16-dev/include -isystem/nix/store/whsx02ym6g30z9rfi85rr8y1jbgqnjyy-libXcomposite-0.4.6-dev/include -isystem/nix/store/3gyzlsirm41nniq146k6vlaj4whif5zi-libXfixes-6.0.1-dev/include -isystem/nix/store/0nc0hc6z0wcrr510kp17y4ijks0qkz6m-libXext-1.3.5-dev/include -isystem/nix/store/fswnrqhs4bq4gzbml6n4wd3fljgxr0q9-libXau-1.0.11-dev/include -isystem/nix/store/16i6g7jij60aany5zxlpzc5ki6k2icqb-libXi-1.8.1-dev/include -isystem/nix/store/5wdb7rmz02w5f354rsdn8yy1sf4g1cgy-libXrender-0.9.11-dev/include -isystem/nix/store/azdnscw08sz28gjxl508wihkpsjdfbm0-libxkbcommon-1.5.0-dev/include -isystem/nix/store/36zynba2fw463yrfv5yhp5wjcsrhm9cn-xcb-util-0.4.1-dev/include -isystem/nix/store/xshncq7dyhprfxhsb5hxa2w2w0lk0xms-xcb-util-image-0.4.1-dev/include -isystem/nix/store/vfnzk0sk4n2xkbmys3xv1i2xpc7zlhh2-xcb-util-keysyms-0.4.1-dev/include -isystem/nix/store/dr4az31r242h6q5rr4h98rihaap9g8a4-xcb-util-renderutil-0.3.10-dev/include -isystem/nix/store/nw16sskyqi0k4nnd6ns8rml4w1sfhzbf-xcb-util-wm-0.4.2-dev/include -isystem/nix/store/843sjip7qjsjq412rdhpb035vm93hg6w-libGL-1.6.0-dev/include -isystem/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/include -I/nix/store/w1ad20gnry020gvpsk01gg88rq17qm11-qtwayland-5.15.10-dev/include -I/nix/store/11v3dp9r29i10iyaa17g4dvknk49b1pr-qtdeclarative-5.15.10-dev/include -I/nix/store/15qfnfa8kzmswaa76ckl207fg7qczpbz-qtsvg-5.15.10-dev/include -isystem/nix/store/00kqi7d8qnh7vzllsn718pv8q46z728y-graphviz-9.0.0/include -I/nix/store/d3gsccwzq0mzhw5h4v6zi8myv9wgafjh-qttools-5.15.10-dev/include -I/nix/store/pfjfmfiv37vmsixi2kgs65yfzgwyb5nl-qtwebengine-5.15.14-dev/include -I/nix/store/z967dvwmwl88hg1rrs491q8ayy50xcfi-qtlocation-5.15.10-dev/include -I/nix/store/s4qa3iz7s9lc5rnc43l0annsg56kl98r-qtmultimedia-5.15.10-dev/include -I/nix/store/iwrvc7909p975aw4kgbcmckp31z2vgck-qtwebchannel-5.15.10-dev/include -isystem/nix/store/p902wdb0mjsbc9frdd3yv85qbwc9qjc8-libtiff-4.5.1-dev/include -isystem/nix/store/lsx6fhyyyrym3wg9xln2lhaj9lnsii5h-libdeflate-1.18/include -isystem/nix/store/vw2lf67sjsw296fky7gf62525s71y8lv-xz-5.4.4-dev/include -isystem/nix/store/j3z2nnqhzjxkyf27y5f9w06j0cs09c4y-libwebp-1.3.2/include -isystem/nix/store/5i1g2whl8cba83xc7ca2apm32sl2xbm2-libsrtp-2.5.0-dev/include -isystem/nix/store/5y0lw8jvml80c1dzwav67qpnxl0lyhak-libvpx-1.13.1-dev/include -isystem/nix/store/m1d3r7v2d95h2cr2gfnrsvydlx24s6al-libopus-1.4-dev/include -isystem/nix/store/0m6m6h78b15x8ink5knvs2z1r04jxywy-libevent-2.1.12-dev/include -isystem/nix/store/582z2ifl0gj3zvzxr08g87svxacdmb8g-ffmpeg-4.4.4-dev/include -isystem/nix/store/vly2ai54m990dr0d23cl7jxq6r4xhbbf-minizip-1.3/include -isystem/nix/store/qrvgf5mvy11iyqkib9zz0pq0fcxrc2kd-snappy-1.1.10-dev/include -isystem/nix/store/pwn8hcavc674ma3crx08i7jx16wpkg16-nss-3.90-dev/include -isystem/nix/store/0nb84rxdp2m3w7bamjmph0bb5yb7ql19-nspr-4.35-dev/include -isystem/nix/store/5prkzfpsimriksa691j4ip7w90gn4ca7-protobuf-3.24.3/include -isystem/nix/store/5lc3sngwjbsxmlw6i0v26gcxizlw3bkq-abseil-cpp-20230125.3/include -isystem/nix/store/bwwxmbip7vl0z1b1370n8gqcsi1zqgva-jsoncpp-1.9.5-dev/include -isystem/nix/store/7ay71ljcrl6b8qib4xpv3929wnrfgppy-alsa-lib-1.2.9-dev/include -isystem/nix/store/9ix0hfvnh9gab6dmvc3ss4gvk7g66jq3-pulseaudio-16.1-dev/include -isystem/nix/store/hnvm61i59h51xw9iip279fy1f6khmjrq-libcap-2.69-dev/include -isystem/nix/store/8lwqn9y4zkz2ybp9wqzncd1ib742qsds-attr-2.5.1-dev/include -isystem/nix/store/hgrr6xxdhlpyg80scqrnshf1ally6d70-pciutils-3.10.0/include -isystem/nix/store/r46vybk5xnhy05ksaidjfjaxhpshf2p0-libXScrnSaver-1.2.4/include -isystem/nix/store/iv42p9izf34nf1zd3cixga0nav14iizf-libXcursor-1.2.1-dev/include -isystem/nix/store/fzbyy2g8wg6iqr4pif5va8mx7763wa7l-libXrandr-1.5.3-dev/include -isystem/nix/store/sf51vza17iqfvggf52398pyryhq9zkay-libpciaccess-0.17/include -isystem/nix/store/qz5n5lpzk4cxvqlvhq2wkxcaz24nypfg-libXtst-1.2.4/include -isystem/nix/store/xjx59ky3a2grfgb63kii7ldx9vhfj0h8-libXdamage-1.1.6-dev/include -isystem/nix/store/bbhs5ib81a9i1jbl1sk5nwq80v4c961g-libxkbfile-1.1.2-dev/include -isystem/nix/store/f1wg0b0gcrpdnj078rwqb5ak8s80l3zs-pipewire-0.2.7-dev/include -isystem/nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include -isystem/nix/store/x1q8l8nayfnqmcz5qcdk1h439axcdfz8-pyside2-5.15.11/include -isystem/nix/store/s00f64lq9wfacr7bvqwqa5fl877yz0bm-shiboken2-5.15.11/include -isystem/nix/store/0b9bsznqs6pdg42dxcwvrlmarjn2p6a1-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/../../../../include/c++/12.3.0 -isystem/nix/store/0b9bsznqs6pdg42dxcwvrlmarjn2p6a1-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/../../../../include/c++/12.3.0/x86_64-unknown-linux-gnu -isystem/nix/store/0b9bsznqs6pdg42dxcwvrlmarjn2p6a1-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/../../../../include/c++/12.3.0/backward -isystem/nix/store/0b9bsznqs6pdg42dxcwvrlmarjn2p6a1-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/include -isystem/nix/store/0b9bsznqs6pdg42dxcwvrlmarjn2p6a1-gcc-12.3.0/include -isystem/nix/store/0b9bsznqs6pdg42dxcwvrlmarjn2p6a1-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/include-fixed -isystem/nix/store/x8lqlydsxbrwvf6p7v18gws8kn1xl37f-glibc-2.38-23-dev/include -fPIC -Wno-constant-logical-operand -std=c++14 -I/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/include/python3.11 -I/nix/store/x1q8l8nayfnqmcz5qcdk1h439axcdfz8-pyside2-5.15.11/include/PySide2 -I/nix/store/x1q8l8nayfnqmcz5qcdk1h439axcdfz8-pyside2-5.15.11/include/PySide2/QtCore -I/nix/store/x1q8l8nayfnqmcz5qcdk1h439axcdfz8-pyside2-5.15.11/include/PySide2/QtGui -I/nix/store/x1q8l8nayfnqmcz5qcdk1h439axcdfz8-pyside2-5.15.11/include/PySide2/QtWidgets -I/build/source/build/src/bindings/CutterBindings -I/build/source/src/core -I/build/source/src/widgets -I/build/source/src/common -I/build/source/src/plugins -I/build/source/src/menus -I/build/source/src -I/nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz -I/nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/sdb -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/include -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/include/QtCore -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/mkspecs/linux-g++ -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/include -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/include/QtWidgets -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/include/QtGui -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/include/QtCore -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/mkspecs/linux-g++ -I/nix/store/843sjip7qjsjq412rdhpb035vm93hg6w-libGL-1.6.0-dev/include -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/include -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/include/QtGui -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/include/QtCore -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/mkspecs/linux-g++ -I/nix/store/843sjip7qjsjq412rdhpb035vm93hg6w-libGL-1.6.0-dev/include -I/build/source/src -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/include -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/include/QtCore -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/mkspecs/linux-g++ -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/include -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/include/QtWidgets -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/include/QtGui -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/include/QtCore -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/mkspecs/linux-g++ -I/nix/store/843sjip7qjsjq412rdhpb035vm93hg6w-libGL-1.6.0-dev/include -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/include -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/include/QtGui -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/include/QtCore -I/nix/store/rclswi560p3z8451679iqcmhirx1krs6-qtbase-5.15.10-dev/mkspecs/linux-g++ -I/nix/store/843sjip7qjsjq412rdhpb035vm93hg6w-libGL-1.6.0-dev/include -I/build/source/src/core -I/build/source/src/widgets -I/build/source/src/common -I/build/source/src/plugins -I/build/source/src/menus -I/build/source/src /build/bindings_OVzLEA.hpp "-DQT_ANNOTATE_ACCESS_SPECIFIER(a)=__attribute__((annotate(#a)))" "-DQT_ANNOTATE_CLASS(type,...)=static_assert(sizeof(#__VA_ARGS__),#type);")
(bindings)     [6s] Generating class model (1111)...                            qt.shiboken: (bindings) /build/source/src/core/Cutter.h:177: Scoped enum 'CutterCore::SeekHistoryType' (class: CutterCore) does not have a type entry
qt.shiboken: (bindings) /build/source/src/core/Cutter.h:262: Scoped enum 'CutterCore::StringTypeFormats' (class: CutterCore) does not have a type entry
qt.shiboken: (bindings) /build/source/src/core/Cutter.h:403: Scoped enum 'CutterCore::HexdumpFormats' (class: CutterCore) does not have a type entry
qt.shiboken: (bindings) /build/source/src/core/MainWindow.h:119: Scoped enum 'MainWindow::AddressTypeHint' (class: MainWindow) does not have a type entry
[WARNING]
(bindings)     [6s] Generating enum model (137)...                              qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_types.h:517: Enum 'RzSysArch' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_diff.h:19: Enum 'rz_diff_op_type_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_log.h:16: Enum 'rz_log_level' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_event.h:30: Enum 'RzEventType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_buf.h:59: Enum 'RzBufferSparseWriteMode' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_float.h:37: Enum 'rz_float_format_enum' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_float.h:57: Enum 'rz_float_format_info' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_float.h:65: Enum 'rz_float_round_enum' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_float.h:74: Enum 'rz_float_exception_enum' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_float.h:87: Enum 'rz_float_speciality_enum' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_num.h:17: Enum 'RzNumCalcToken' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_panels.h:10: Enum 'RzPanelLayout' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_panels.h:16: Enum 'RzPanelType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_panels.h:21: Enum 'RzPanelEdge' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_json.h:28: Enum 'rz_json_type_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_spaces.h:33: Enum 'RzSpaceEventType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_str.h:13: Enum 'RzStrType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_str.h:19: Enum 'RzStrEnc' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_subprocess.h:14: Enum 'rz_subprocess_pipe_create_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_subprocess.h:32: Enum 'rz_process_wait_reason_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_subprocess.h:38: Enum 'rz_subprocess_fork_mode_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_lang_byte_array.h:14: Enum 'rz_lang_byte_array_type_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_cons.h:167: Anonymous enum (ALPHA_RESET, ... , ALPHA_FGBG) does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_cons.h:171: Anonymous enum (RZ_CONS_ATTR_BOLD, ... , RZ_CONS_ATTR_BLINK) does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_cons.h:441: Enum 'RzConsColorMode' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_cons.h:448: Enum 'RzVirtTermMode' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_cons.h:460: Enum 'RzConsPalSeekMode' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_cons.h:501: Enum 'MouseEvent' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_cons.h:765: Anonymous enum (PAL_PROMPT, ... , PAL_FF) does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_cons.h:789: Anonymous enum (LINE_NONE, ... , LINE_NOSYM_HORIZ) does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_cons.h:798: Enum 'RViMode' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_cons.h:1111: Enum 'RzLinePromptType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_lib.h:35: Enum 'RzLibType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_reg.h:20: Enum 'RzRegisterType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_reg.h:42: Enum 'RzRegisterId' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_print.h:45: Enum 'RzAsmTokenType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_demangler.h:16: Enum 'RzDemanglerFlag' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_hash.h:17: Enum 'RzHashStatus' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_bin_dwarf.h:687: Enum 'RzBinDwarfAttrKind' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_bin_dwarf.h:858: Enum 'RzBinDwarfLineOpType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_bin_dwarf.h:906: Enum 'RzBinDwarfLineInfoMask' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_type.h:54: Enum 'RzTypeAttributeMask' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_type.h:61: Enum 'RzTypeTypeclass' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_type.h:72: Enum 'RzBaseTypeKind' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_type.h:127: Enum 'RzTypeKind' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_type.h:134: Enum 'RzTypeIdentifierKind' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_type.h:188: Enum 'RzTypeCond' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_type.h:220: Enum 'RzTypePrintOpts' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_cmd.h:17: Enum 'rz_cmd_status_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_cmd.h:30: Enum 'rz_cmd_arg_type_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_cmd.h:72: Enum 'rz_cmd_escape_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_cmd.h:83: Enum 'RzOutputMode' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_cmd.h:344: Enum 'rz_cmd_desc_type_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_pdb.h:84: Enum 'RzPdbTpiCallingConvention' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_pdb.h:114: Enum 'RzPdbTpiStreamVersion' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_pdb.h:161: Enum 'pdb_stream_index_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_pdb.h:180: Enum 'pdb_stream_version' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_bin.h:136: Enum 'RzBinSpecialSymbol' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_bin.h:145: Enum 'RzBinLanguage' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_bin.h:167: Anonymous enum (RZ_BIN_CLASS_PRIVATE, ... , RZ_BIN_CLASS_PROTECTED) does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_bin.h:174: Enum 'RzBinRelocType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_bin.h:182: Anonymous enum (RZ_BIN_TYPE_DEFAULT, RZ_BIN_TYPE_CORE) does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_search.h:15: Anonymous enum (RZ_SEARCH_ESIL, ... , RZ_SEARCH_LAST) does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_il/definitions/sort.h:23: Enum 'RzILTypePure' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_il/definitions/sort.h:79: Enum 'RzILTypeEffect' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_il/definitions/label.h:17: Enum 'RzILEffectLabelType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_il/definitions/variable.h:46: Enum 'RzILVarKind' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_il/rz_il_opcodes.h:518: Enum 'RzILOpPureCode' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_il/rz_il_opcodes.h:775: Enum 'RzILOpEffectCode' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_il/rz_il_events.h:19: Enum 'rz_il_event_id_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:71: Enum 'RzAnalysisDataInfoType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:97: Enum 'rz_analysis_arch_info_type_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:115: Anonymous enum (RZ_ANALYSIS_FQUALIFIER_NONE, ... , RZ_ANALYSIS_FQUALIFIER_VIRTUAL) does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:126: Enum 'RzAnalysisFcnType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:194: Enum 'RzAnalysisMetaType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:217: Enum 'RzAnalysisOpFamily' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:253: Enum 'RzAnalysisOpPrefix' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:267: Enum '_RzAnalysisOpType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:347: Enum 'RzAnalysisOpMask' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:358: Enum 'RzAnalysisStackOp' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:368: Anonymous enum (RZ_ANALYSIS_REFLINE_TYPE_UTF8, ... , RZ_ANALYSIS_REFLINE_TYPE_MIDDLE_AFTER) does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:376: Enum 'RzAnalysisBBEndCause' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:444: Enum 'RzAnalysisCPPABI' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:527: Enum 'rz_analysis_addr_hint_type_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:629: Enum 'RzAnalysisVarAccessType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:653: Enum 'RzAnalysisVarStorageType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:692: Enum 'rz_analysis_var_kind_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:728: Enum 'RzAnalysisValueAccess' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:734: Enum 'RzAnalysisValueType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:757: Enum 'RzAnalysisOpDirection' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:764: Enum 'rz_analysis_data_type_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:883: Enum 'RzAnalysisXRefType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:925: Anonymous enum (RZ_ANALYSIS_ESIL_FLAG_ZERO, ... , RZ_ANALYSIS_ESIL_FLAG_SIGN) does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:934: Anonymous enum (RZ_ANALYSIS_TRAP_NONE, ... , RZ_ANALYSIS_TRAP_HALT) does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:948: Anonymous enum (RZ_ANALYSIS_ESIL_PARM_INVALID, ... , RZ_ANALYSIS_ESIL_PARM_NUM) does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:1145: Enum 'RzAnalysisILStepResult' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:1161: Anonymous enum (RZ_ANALYSIS_ESIL_OP_TYPE_UNKNOWN, ... , RZ_ANALYSIS_ESIL_OP_TYPE_CUSTOM) does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:1186: Enum 'RzAnalysisEsilBlockEnterType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:1511: Enum 'RzILTraceOpType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:1529: Enum 'RzILTraceInsOp' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:1732: Enum 'RzAnalysisSimilarity' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:1848: Enum 'RzAnalysisDataKind' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:2066: Enum 'RzAnalysisMethodType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_analysis.h:2095: Enum 'RzAnalysisClassErr' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_asm.h:48: Anonymous enum (RZ_ASM_SYNTAX_NONE, ... , RZ_ASM_SYNTAX_JZ) does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_asm.h:57: Anonymous enum (RZ_ASM_MOD_RAWVALUE, ... , RZ_ASM_MOD_SRCREG2) does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_flirt.h:23: Enum 'rz_flirt_sig_arch_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_flirt.h:185: Enum 'rz_flirt_node_optimization_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_flirt.h:191: Enum 'rz_flirt_file_type_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_bp.h:25: Anonymous enum (RZ_BP_TYPE_SW, ... , RZ_BP_TYPE_DELETE) does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_debug.h:59: Enum 'RzDebugPidState' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_debug.h:69: Enum 'RzDebugSignalMode' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_debug.h:80: Enum 'RzDebugRecoilMode' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_debug.h:89: Enum 'RzDebugReasonType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_crypto.h:14: Anonymous enum (RZ_CRYPTO_MODE_ECB, ... , RZ_CRYPTO_MODE_CFB) does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_crypto.h:22: Anonymous enum (RZ_CRYPTO_DIR_ENCRYPT, RZ_CRYPTO_DIR_DECRYPT) does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_annotated_code.h:13: Enum 'rz_syntax_highlight_type_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_util/rz_annotated_code.h:25: Enum 'rz_code_annotation_type_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_heap_glibc.h:169: Enum 'tcache_type' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_heap_glibc.h:264: Enum 'rz_heap_bin_type' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_core.h:82: Enum 'RzCoreWriteOp' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_core.h:112: Enum 'RAutocompleteType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_core.h:165: Enum 'rz_core_autocomplete_types_t' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_core.h:672: Enum 'rz_core_analysis_name_type' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_core.h:690: Enum 'RzCoreAnalysisType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_core.h:748: Enum 'RzCoreGraphFormat' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_core.h:763: Enum 'RzCoreGraphType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_core.h:1030: Enum 'RzCorePrintFormatType' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_core.h:1049: Enum 'RzCorePrintDisasmStringsMode' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_core.h:1126: Enum 'RzTaskState' does not have a type entry
qt.shiboken: (bindings) /nix/store/zi29fx5zq0q6blynpsj2rri0b2y1156j-rizin-0.6.3/include/librz/rz_project.h:19: Enum 'rz_project_err' does not have a type entry
qt.shiboken: (bindings) /build/source/src/common/Configuration.h:21: Enum 'ColorFlags' does not have a type entry
qt.shiboken: (bindings) /build/source/src/widgets/MemoryDockWidget.h:10: Scoped enum 'MemoryWidgetType' does not have a type entry
[WARNING]
(bindings)     [6s] Generating namespace model (78)...                          [OK]
(bindings)     [6s] Resolving typedefs (1062)...                                qt.shiboken: (bindings) template baseclass 'QCborStreamReader::StringResult<QByteArray>' of 'QCborStringResultByteArray' is not known
qt.shiboken: (bindings) template baseclass 'QCborStreamReader::StringResult<QString>' of 'QCborStringResultString' is not known
qt.shiboken: (bindings) /build/source/src/core/Cutter.h:270: Stripping argument #3 of void CutterCore::setAsString(RVA,int,CutterCore::StringTypeFormats) due to unmatched type "CutterCore::StringTypeFormats" with default expression "StringTypeFormats::None".
qt.shiboken: (bindings) /build/source/src/core/Cutter.h:339: Stripping argument #1 of void CutterCore::updateSeek(CutterCore::SeekHistoryType) due to unmatched type "CutterCore::SeekHistoryType" with default expression "SeekHistoryType::New".
qt.shiboken: (bindings) /build/source/src/core/Cutter.h:815: Stripping argument #2 of void CutterCore::seekChanged(RVA,CutterCore::SeekHistoryType) due to unmatched type "CutterCore::SeekHistoryType" with default expression "SeekHistoryType::New".
qt.shiboken: (bindings) skipping field 'Configuration::relevantThemes' with unmatched type 'QHash'
qt.shiboken: (bindings) skipping field 'Configuration::cutterOptionColors' with unmatched type 'QHash'
qt.shiboken: (bindings) /build/source/src/core/MainWindow.h:120: Stripping argument #3 of QMenu* MainWindow::createShowInMenu(QWidget*,RVA,MainWindow::AddressTypeHint) due to unmatched type "MainWindow::AddressTypeHint" with default expression "AddressTypeHint::Unknown".
qt.shiboken: (bindings) /build/source/src/core/MainWindow.h:281: Stripping argument #1 of void MainWindow::displayInitialOptionsDialog(const InitialOptions&,bool) due to unmatched type "const InitialOptions&" with default expression "InitialOptions()".
[WARNING]
(bindings)     [7s] Fixing class inheritance...                                 [OK]
(bindings)     [7s] Detecting inconsistencies in class model...                 [OK]
(bindings)     [7s] Detecting inconsistencies in typesystem (5133)...           [OK]
(bindings)     [7s] Checking inconsistencies in function modifications...       [OK]
(bindings)     [7s] Writing log files...                                        [OK]
(bindings)     [7s] Running Source generator...                                 qt.shiboken: (bindings) /build/source/src/core/Cutter.h:239: There's no user provided way (conversion rule, argument removal, custom code, etc) to handle the primitive type 'unsigned long long *' of argument 2 in function 'CutterCore::nearestFlag(unsigned long long offset, unsigned long long * flagOffsetOut)'.
qt.shiboken: (bindings) Typedef used on signal CutterCore::breakpointsChanged(unsigned long long offset)
qt.shiboken: (bindings) Typedef used on signal CutterCore::commentsChanged(unsigned long long addr)
qt.shiboken: (bindings) Typedef used on signal CutterCore::functionRenamed(const unsigned long long offset, const QString & new_name)
qt.shiboken: (bindings) Typedef used on signal CutterCore::instructionChanged(unsigned long long offset)
qt.shiboken: (bindings) Typedef used on signal CutterCore::seekChanged(unsigned long long offset)
[WARNING]
(bindings)     [8s] Running Header generator...                                 [OK]
Done, (bindings) 8s, 154 warnings (457 known issues)
[ 13%] Building CXX object src/CMakeFiles/Cutter.dir/Cutter_autogen/mocs_compilation.cpp.o
[ 14%] Building CXX object src/CMakeFiles/Cutter.dir/Main.cpp.o
[ 14%] Building CXX object src/CMakeFiles/Cutter.dir/core/Cutter.cpp.o
[ 15%] Building CXX object src/CMakeFiles/Cutter.dir/core/CutterJson.cpp.o
[ 15%] Building CXX object src/CMakeFiles/Cutter.dir/core/RizinCpp.cpp.o
[ 15%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/EditStringDialog.cpp.o
[ 16%] Building CXX object src/CMakeFiles/Cutter.dir/core/Basefind.cpp.o
[ 17%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/WriteCommandsDialogs.cpp.o
[ 17%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/DisassemblerGraphView.cpp.o
[ 18%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/OverviewView.cpp.o
[ 18%] Building CXX object src/CMakeFiles/Cutter.dir/common/DisassemblyPreview.cpp.o
/build/source/src/core/Cutter.cpp: In lambda function:
/build/source/src/core/Cutter.cpp:2375:44: warning: cast between incompatible function types from 'int (*)(RzDebug*)' {aka 'int (*)(rz_debug_t*)'} to 'RzConsBreak' {aka 'void (*)(void*)'} [-Wcast-function-type]
 2375 |                         rz_cons_break_push(reinterpret_cast<RzConsBreak>(rz_debug_stop), core->dbg);
      |                                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[ 19%] Building CXX object src/CMakeFiles/Cutter.dir/common/RichTextPainter.cpp.o
[ 19%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/InitialOptionsDialog.cpp.o
[ 20%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/AboutDialog.cpp.o
[ 20%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/CommentsDialog.cpp.o
[ 21%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/EditInstructionDialog.cpp.o
[ 21%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/FlagDialog.cpp.o
[ 22%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/GlobalVariableDialog.cpp.o
[ 22%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/RemoteDebugDialog.cpp.o
[ 23%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/NativeDebugDialog.cpp.o
[ 23%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/XrefsDialog.cpp.o
[ 24%] Building CXX object src/CMakeFiles/Cutter.dir/core/MainWindow.cpp.o
[ 24%] Building CXX object src/CMakeFiles/Cutter.dir/common/Helpers.cpp.o
[ 25%] Building CXX object src/CMakeFiles/Cutter.dir/common/Highlighter.cpp.o
[ 25%] Building CXX object src/CMakeFiles/Cutter.dir/common/MdHighlighter.cpp.o
[ 26%] Building CXX object src/CMakeFiles/Cutter.dir/common/DirectionalComboBox.cpp.o
[ 26%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/preferences/AsmOptionsWidget.cpp.o
[ 27%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/NewFileDialog.cpp.o
[ 27%] Building CXX object src/CMakeFiles/Cutter.dir/common/AnalysisTask.cpp.o
[ 28%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/CommentsWidget.cpp.o
[ 28%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/ConsoleWidget.cpp.o
[ 29%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/Dashboard.cpp.o
[ 29%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/EntrypointWidget.cpp.o
[ 30%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/ExportsWidget.cpp.o
[ 30%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/FlagsWidget.cpp.o
[ 31%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/FunctionsWidget.cpp.o
/build/source/src/widgets/ConsoleWidget.cpp: In member function 'void ConsoleWidget::sendToStdin(const QString&)':
/build/source/src/widgets/ConsoleWidget.cpp:253:10: warning: ignoring return value of 'ssize_t write(int, const void*, size_t)' declared with attribute 'warn_unused_result' [-Wunused-result]
  253 |     write(stdinFile, (input + "\n").toStdString().c_str(), input.size() + 1);
      |     ~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/src/widgets/ConsoleWidget.cpp: In member function 'void ConsoleWidget::redirectOutput()':
/build/source/src/widgets/ConsoleWidget.cpp:472:9: warning: ignoring return value of 'int pipe(int*)' declared with attribute 'warn_unused_result' [-Wunused-result]
  472 |     pipe(redirectPipeFds);
      |     ~~~~^~~~~~~~~~~~~~~~~
[ 31%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/GlobalsWidget.cpp.o
[ 32%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/ImportsWidget.cpp.o
[ 32%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/Omnibar.cpp.o
[ 33%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/RelocsWidget.cpp.o
[ 33%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/SectionsWidget.cpp.o
[ 34%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/SegmentsWidget.cpp.o
[ 35%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/StringsWidget.cpp.o
[ 35%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/SymbolsWidget.cpp.o
[ 36%] Building CXX object src/CMakeFiles/Cutter.dir/menus/DisassemblyContextMenu.cpp.o
[ 36%] Building CXX object src/CMakeFiles/Cutter.dir/menus/DecompilerContextMenu.cpp.o
[ 37%] Building CXX object src/CMakeFiles/Cutter.dir/menus/FlirtContextMenu.cpp.o
[ 37%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/DisassemblyWidget.cpp.o
[ 38%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/HexdumpWidget.cpp.o
[ 38%] Building CXX object src/CMakeFiles/Cutter.dir/common/Configuration.cpp.o
[ 39%] Building CXX object src/CMakeFiles/Cutter.dir/common/Colors.cpp.o
[ 39%] Building CXX object src/CMakeFiles/Cutter.dir/common/TempConfig.cpp.o
[ 40%] Building CXX object src/CMakeFiles/Cutter.dir/common/SvgIconEngine.cpp.o
[ 40%] Building CXX object src/CMakeFiles/Cutter.dir/common/SyntaxHighlighter.cpp.o
[ 41%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/DecompilerWidget.cpp.o
[ 41%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/VisualNavbar.cpp.o
[ 42%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/GraphView.cpp.o
[ 42%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/preferences/PreferencesDialog.cpp.o
[ 43%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/preferences/AppearanceOptionsWidget.cpp.o
[ 43%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/preferences/GraphOptionsWidget.cpp.o
[ 44%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/preferences/PreferenceCategory.cpp.o
[ 44%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/preferences/InitializationFileEditor.cpp.o
[ 45%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/QuickFilterView.cpp.o
[ 45%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/ClassesWidget.cpp.o
[ 46%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/ResourcesWidget.cpp.o
[ 46%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/VTablesWidget.cpp.o
[ 47%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/TypesWidget.cpp.o
[ 47%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/HeadersWidget.cpp.o
[ 48%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/SearchWidget.cpp.o
[ 48%] Building CXX object src/CMakeFiles/Cutter.dir/CutterApplication.cpp.o
[ 49%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/RizinPluginsDialog.cpp.o
[ 49%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/CutterDockWidget.cpp.o
[ 50%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/CutterTreeWidget.cpp.o
[ 50%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/GraphWidget.cpp.o
[ 51%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/OverviewWidget.cpp.o
[ 51%] Building CXX object src/CMakeFiles/Cutter.dir/common/JsonModel.cpp.o
[ 52%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/VersionInfoDialog.cpp.o
[ 52%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/FlirtWidget.cpp.o
[ 53%] Building CXX object src/CMakeFiles/Cutter.dir/common/AsyncTask.cpp.o
[ 53%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/AsyncTaskDialog.cpp.o
[ 54%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/StackWidget.cpp.o
[ 54%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/RegistersWidget.cpp.o
[ 55%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/ThreadsWidget.cpp.o
[ 55%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/ProcessesWidget.cpp.o
[ 56%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/BacktraceWidget.cpp.o
[ 56%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/MapFileDialog.cpp.o
[ 57%] Building CXX object src/CMakeFiles/Cutter.dir/common/CommandTask.cpp.o
[ 57%] Building CXX object src/CMakeFiles/Cutter.dir/common/ProgressIndicator.cpp.o
[ 58%] Building CXX object src/CMakeFiles/Cutter.dir/common/RizinTask.cpp.o
[ 58%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/RizinTaskDialog.cpp.o
[ 59%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/DebugActions.cpp.o
[ 60%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/MemoryMapWidget.cpp.o
[ 60%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/preferences/DebugOptionsWidget.cpp.o
[ 61%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/preferences/PluginsOptionsWidget.cpp.o
[ 61%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/BreakpointWidget.cpp.o
[ 62%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/BreakpointsDialog.cpp.o
[ 62%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/AttachProcDialog.cpp.o
[ 63%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/RegisterRefsWidget.cpp.o
[ 63%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/SetToDataDialog.cpp.o
[ 64%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/EditVariablesDialog.cpp.o
[ 64%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/EditFunctionDialog.cpp.o
[ 65%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/CutterTreeView.cpp.o
[ 65%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/ComboQuickFilterView.cpp.o
[ 66%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/HexdumpRangeDialog.cpp.o
[ 66%] Building CXX object src/CMakeFiles/Cutter.dir/common/CutterSeekable.cpp.o
[ 67%] Building CXX object src/CMakeFiles/Cutter.dir/common/RefreshDeferrer.cpp.o
[ 67%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/WelcomeDialog.cpp.o
[ 68%] Building CXX object src/CMakeFiles/Cutter.dir/common/RunScriptTask.cpp.o
[ 68%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/EditMethodDialog.cpp.o
[ 69%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/TypesInteractionDialog.cpp.o
[ 69%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/SdbWidget.cpp.o
[ 70%] Building CXX object src/CMakeFiles/Cutter.dir/plugins/PluginManager.cpp.o
[ 70%] Building CXX object src/CMakeFiles/Cutter.dir/common/BasicBlockHighlighter.cpp.o
[ 71%] Building CXX object src/CMakeFiles/Cutter.dir/common/BasicInstructionHighlighter.cpp.o
[ 71%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/ColorPicker.cpp.o
[ 72%] Building CXX object src/CMakeFiles/Cutter.dir/common/ColorThemeWorker.cpp.o
[ 72%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/ColorThemeComboBox.cpp.o
[ 73%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/ColorThemeListView.cpp.o
[ 73%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/preferences/ColorThemeEditDialog.cpp.o
[ 74%] Building CXX object src/CMakeFiles/Cutter.dir/common/UpdateWorker.cpp.o
[ 74%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/MemoryDockWidget.cpp.o
[ 75%] Building CXX object src/CMakeFiles/Cutter.dir/common/BugReporting.cpp.o
[ 75%] Building CXX object src/CMakeFiles/Cutter.dir/common/HighDpiPixmap.cpp.o
[ 76%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/GraphGridLayout.cpp.o
[ 76%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/HexWidget.cpp.o
[ 77%] Building CXX object src/CMakeFiles/Cutter.dir/common/SelectionHighlight.cpp.o
[ 77%] Building CXX object src/CMakeFiles/Cutter.dir/common/Decompiler.cpp.o
[ 78%] Building CXX object src/CMakeFiles/Cutter.dir/menus/AddressableItemContextMenu.cpp.o
[ 78%] Building CXX object src/CMakeFiles/Cutter.dir/common/AddressableItemModel.cpp.o
[ 79%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/ListDockWidget.cpp.o
[ 79%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/MultitypeFileSaveDialog.cpp.o
[ 80%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/BoolToggleDelegate.cpp.o
[ 80%] Building CXX object src/CMakeFiles/Cutter.dir/common/IOModesController.cpp.o
[ 81%] Building CXX object src/CMakeFiles/Cutter.dir/common/SettingsUpgrade.cpp.o
[ 81%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/LayoutManager.cpp.o
[ 82%] Building CXX object src/CMakeFiles/Cutter.dir/common/CutterLayout.cpp.o
[ 82%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/GraphHorizontalAdapter.cpp.o
[ 83%] Building CXX object src/CMakeFiles/Cutter.dir/common/ResourcePaths.cpp.o
[ 83%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/CutterGraphView.cpp.o
[ 84%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/SimpleTextGraphView.cpp.o
[ 85%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/RizinGraphWidget.cpp.o
[ 85%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/CallGraph.cpp.o
[ 86%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/AddressableDockWidget.cpp.o
In file included from /build/source/src/widgets/GraphGridLayout.cpp:1:
In member function 'GraphGridLayout::GridBlock& GraphGridLayout::GridBlock::operator=(const GraphGridLayout::GridBlock&)',
    inlined from 'virtual void GraphGridLayout::CalculateLayout(GraphLayout::Graph&, long long unsigned int, int&, int&) const' at /build/source/src/widgets/GraphGridLayout.cpp:293:45:
/build/source/src/widgets/GraphGridLayout.h:37:12: warning: 'block' may be used uninitialized [-Wmaybe-uninitialized]
   37 |     struct GridBlock
      |            ^~~~~~~~~
/build/source/src/widgets/GraphGridLayout.cpp: In member function 'virtual void GraphGridLayout::CalculateLayout(GraphLayout::Graph&, long long unsigned int, int&, int&) const':
/build/source/src/widgets/GraphGridLayout.cpp:291:19: note: 'block' declared here
  291 |         GridBlock block;
      |                   ^~~~~
[ 86%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/preferences/AnalysisOptionsWidget.cpp.o
[ 87%] Building CXX object src/CMakeFiles/Cutter.dir/common/DecompilerHighlighter.cpp.o
[ 87%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/GlibcHeapInfoDialog.cpp.o
[ 88%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/HeapDockWidget.cpp.o
[ 88%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/GlibcHeapWidget.cpp.o
[ 89%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/GlibcHeapBinsDialog.cpp.o
[ 89%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/HeapBinsGraphView.cpp.o
[ 90%] Building CXX object src/CMakeFiles/Cutter.dir/dialogs/ArenaInfoDialog.cpp.o
[ 90%] Building CXX object src/CMakeFiles/Cutter.dir/tools/basefind/BaseFindDialog.cpp.o
[ 91%] Building CXX object src/CMakeFiles/Cutter.dir/tools/basefind/BaseFindSearchDialog.cpp.o
[ 91%] Building CXX object src/CMakeFiles/Cutter.dir/tools/basefind/BaseFindResultsDialog.cpp.o
[ 92%] Building CXX object src/CMakeFiles/Cutter.dir/common/QtResImporter.cpp.o
[ 92%] Building CXX object src/CMakeFiles/Cutter.dir/common/PythonManager.cpp.o
[ 93%] Building CXX object src/CMakeFiles/Cutter.dir/common/PythonAPI.cpp.o
[ 93%] Building CXX object src/CMakeFiles/Cutter.dir/widgets/GraphvizLayout.cpp.o
In file included from /nix/store/s00f64lq9wfacr7bvqwqa5fl877yz0bm-shiboken2-5.15.11/include/shiboken2/sbkpython.h:77,
                 from /nix/store/s00f64lq9wfacr7bvqwqa5fl877yz0bm-shiboken2-5.15.11/include/shiboken2/shiboken.h:43,
                 from /build/source/src/common/PythonManager.cpp:14:
/nix/store/s00f64lq9wfacr7bvqwqa5fl877yz0bm-shiboken2-5.15.11/include/shiboken2/pep384impl.h:337:3: error: #error Please check the buffer compatibility for this python version!
  337 | # error Please check the buffer compatibility for this python version!
      |   ^~~~~
[ 94%] Building CXX object src/CMakeFiles/Cutter.dir/bindings/CutterBindings/cutterbindings_module_wrapper.cpp.o
[ 94%] Building CXX object src/CMakeFiles/Cutter.dir/bindings/CutterBindings/cuttercore_wrapper.cpp.o
[ 95%] Building CXX object src/CMakeFiles/Cutter.dir/bindings/CutterBindings/configuration_wrapper.cpp.o
[ 95%] Building CXX object src/CMakeFiles/Cutter.dir/bindings/CutterBindings/mainwindow_wrapper.cpp.o
[ 96%] Building CXX object src/CMakeFiles/Cutter.dir/bindings/CutterBindings/basicblockhighlighter_wrapper.cpp.o
/build/source/src/common/PythonManager.cpp: In member function 'void PythonManager::initPythonHome()':
/build/source/src/common/PythonManager.cpp:61:25: warning: 'void Py_SetPythonHome(const wchar_t*)' is deprecated [-Wdeprecated-declarations]
   61 |         Py_SetPythonHome(pythonHome);
      |         ~~~~~~~~~~~~~~~~^~~~~~~~~~~~
In file included from /nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/include/python3.11/Python.h:94,
                 from /build/source/src/common/PythonAPI.h:5,
                 from /build/source/src/common/PythonManager.cpp:3:
/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/include/python3.11/pylifecycle.h:40:38: note: declared here
   40 | Py_DEPRECATED(3.11) PyAPI_FUNC(void) Py_SetPythonHome(const wchar_t *);
      |                                      ^~~~~~~~~~~~~~~~
/build/source/src/common/PythonManager.cpp: In member function 'void PythonManager::initialize()':
/build/source/src/common/PythonManager.cpp:81:23: warning: 'void PyEval_InitThreads()' is deprecated [-Wdeprecated-declarations]
   81 |     PyEval_InitThreads();
      |     ~~~~~~~~~~~~~~~~~~^~
In file included from /nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/include/python3.11/Python.h:95:
/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/include/python3.11/ceval.h:132:37: note: declared here
  132 | Py_DEPRECATED(3.9) PyAPI_FUNC(void) PyEval_InitThreads(void);
      |                                     ^~~~~~~~~~~~~~~~~~
make[2]: *** [src/CMakeFiles/Cutter.dir/build.make:2525: src/CMakeFiles/Cutter.dir/common/PythonManager.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:101: src/CMakeFiles/Cutter.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
This PR also fixes the `renderdoc` package. I tested the resulting binary and it works for replaying some old traces and capturing new ones.
