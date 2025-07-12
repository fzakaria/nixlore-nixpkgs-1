From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk8: 8u442-b06 -> 8u462-b08
Date: Sat, 12 Jul 2025 15:16:25 +0000
Message-ID: <406572.c3065656239@nixpkgs.nixlore.dev>
In-Reply-To: <406572@nixpkgs.nixlore.dev>
References: <406572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406572#issuecomment-3065656239
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 406572`
Commit: `43c34bab97fb6f10d017215594d9274d8c3159e2`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- openmodelica.combined
- openmodelica.omedit
- openmodelica.omshell

  :x: 7 packages failed to build:

- linuxPackages_latest-libre.virtualbox (linuxKernel.packages.linux_latest_libre.virtualbox)
- linuxPackages-libre.virtualbox (linuxKernel.packages.linux_libre.virtualbox)
- mozart2
- openmodelica.omplot
- openmodelica.omsimulator
- python313Packages.databricks-connect
- python313Packages.databricks-connect.dist

  :white_check_mark: 130 packages built:

- DisnixWebService
- adoptopenjdk-icedtea-web
- androidenv.androidPkgs.tools
- androidenv.test-suite
- astral
- batik
- brmodelo
- buck
- charles3
- collabora-online
- dbus_java
- diffoscope
- diffoscope.dist
- diffoscope.man
- dirbuster
- domination
- drip
- e-imzo
- elasticmq-server-bin
- freeipa
- freemind
- freetts
- galen
- gdlauncher-carbon
- groove
- hadoop2
- ili2c
- jasmin
- javaCup
- javacc
- jdepend
- jdk8 (openjdk8)
- jdk8.debug (openjdk8.debug)
- jre8 (jdk8.jre, jre8.debug, jre8.jre, openjdk8.jre)
- jdk8_headless (openjdk8_headless)
- jdk8_headless.debug (openjdk8_headless.debug)
- jre8_headless (jdk8_headless.jre, jre8_headless.debug, jre8_headless.jre, openjdk8_headless.jre)
- jflap
- jing (jing-trang)
- jitsi
- jmol
- jpexs
- jpsxdec
- jquake
- jupyter-all
- jxplorer
- kaitai-struct-compiler
- libmatthew_java
- libreoffice-collabora
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt-fresh
- libreoffice-qt-fresh-unwrapped
- libreoffice-qt6-fresh
- libreoffice-qt6-fresh-unwrapped
- linuxKernel.packages.linux_5_10.virtualbox
- linuxPackages_5_10_hardened.virtualbox (linuxKernel.packages.linux_5_10_hardened.virtualbox)
- linuxKernel.packages.linux_5_15.virtualbox
- linuxPackages_5_15_hardened.virtualbox (linuxKernel.packages.linux_5_15_hardened.virtualbox)
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_6_1.virtualbox
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_12.virtualbox)
- linuxPackages_hardened.virtualbox (linuxPackages_6_12_hardened.virtualbox)
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_6_15.virtualbox)
- linuxPackages_6_1_hardened.virtualbox (linuxKernel.packages.linux_6_1_hardened.virtualbox)
- linuxKernel.packages.linux_6_6.virtualbox
- linuxPackages_6_6_hardened.virtualbox (linuxKernel.packages.linux_6_6_hardened.virtualbox)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox, linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- mercury
- minecraftServers.vanilla-1-10
- minecraftServers.vanilla-1-11
- minecraftServers.vanilla-1-12
- minecraftServers.vanilla-1-13
- minecraftServers.vanilla-1-14
- minecraftServers.vanilla-1-15
- minecraftServers.vanilla-1-16
- minecraftServers.vanilla-1-2
- minecraftServers.vanilla-1-3
- minecraftServers.vanilla-1-4
- minecraftServers.vanilla-1-5
- minecraftServers.vanilla-1-6
- minecraftServers.vanilla-1-7
- minecraftServers.vanilla-1-8
- minecraftServers.vanilla-1-9
- modrinth-app
- monosat
- munin
- notmuch-bower
- openmodelica.omcompiler
- openmodelica.omlibrary
- openmodelica.omparser
- opentsdb
- perl538Packages.InlineJava
- perl538Packages.InlineJava.devdoc
- perl540Packages.InlineJava
- perl540Packages.InlineJava.devdoc
- pmd
- prismlauncher
- processing
- python312Packages.databricks-connect
- python312Packages.databricks-connect.dist
- python312Packages.monosat
- python312Packages.monosat.dist
- python313Packages.monosat
- python313Packages.monosat.dist
- rhino
- roomeqwizard
- scala-runners
- scalafix
- scli
- signal-cli
- slipstream
- tests.pkgs-lib
- tlaplus
- udig
- virtualbox
- virtualbox.modsrc
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
- virtualboxKvm
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc
- xmage
- xmloscopy
- xtreemfs

---

Error logs: `x86_64-linux`

mozart2
<pre>In file included from /build/mozart2-2.0.1-Source/vm/boostenv/main/boostenvbigint-decl.hh:33:
In file included from include/boost/multiprecision/cpp_int.hpp:19:
In file included from include/boost/multiprecision/number.hpp:11:
In file included from include/boost/multiprecision/detail/precision.hpp:9:
In file included from include/boost/multiprecision/traits/is_variable_precision.hpp:9:
In file included from include/boost/multiprecision/detail/number_base.hpp:34:
In file included from include/boost/math/tools/complex.hpp:14:
In file included from include/boost/math/tools/is_detected.hpp:11:
include/boost/math/tools/type_traits.hpp:299:12: error: no member named 'decay_t' in namespace 'std'
  299 | using std::decay_t;
      |       ~~~~~^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
fatal error: too many errors emitted, stopping now [-ferror-limit=]
2 warnings and 20 errors generated.
make[2]: *** [vm/boostenv/main/CMakeFiles/mozartvmboost.dir/build.make:79: vm/boostenv/main/CMakeFiles/mozartvmboost.dir/boostvm.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
2 warnings and 20 errors generated.
make[2]: *** [vm/boostenv/main/CMakeFiles/mozartvmboost.dir/build.make:93: vm/boostenv/main/CMakeFiles/mozartvmboost.dir/boostenvmodules.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:871: vm/boostenv/main/CMakeFiles/mozartvmboost.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>

openmodelica.omplot
<pre>.18.0/include/omc/c -I. -I../../qwt/src -I/nix/store/y92qykxmrhf0a3nrmwr9nkpk69bbhklv-qtsvg-5.15.17-dev/include/QtSvg -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtPrintSupport -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtWidgets -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtGui -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtCore -I../generatedfiles/moc -I/nix/store/aaf0xc8xw2m8hzijrx5jn6wm8vbykk41-libglvnd-1.7.0-dev/include -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/mkspecs/linux-clang -o moc_PlotWindow.o ../generatedfiles/moc/moc_PlotWindow.cpp
/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/bin/moc -DQT_NO_DEBUG -DQT_SVG_LIB -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB --include /build/OpenModelica-49be4fa/OMPlot/OMPlot/generatedfiles/moc/moc_predefs.h -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/mkspecs/linux-clang -I/build/OpenModelica-49be4fa/OMPlot/OMPlot/OMPlotGUI -I/nix/store/43z7iyrj0lbj2gx35n5g32ixsdkzrknh-omcompiler-1.18.0/include/omplot/qwt -I/nix/store/43z7iyrj0lbj2gx35n5g32ixsdkzrknh-omcompiler-1.18.0/include/omc/c -I/build/OpenModelica-49be4fa/OMPlot/OMPlot/OMPlotGUI -I/build/OpenModelica-49be4fa/OMPlot/qwt/src -I/nix/store/y92qykxmrhf0a3nrmwr9nkpk69bbhklv-qtsvg-5.15.17-dev/include/QtSvg -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtPrintSupport -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtWidgets -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtGui -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtCore -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include -I/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include -I/nix/store/lxc9mlsw66sxhbv2kys59a2c7rx3np9b-libxslt-1.1.43-dev/include -I/nix/store/k0699a27nkj4c2xn67bjcpfa08nqn9l4-openssl-3.4.1-dev/include -I/nix/store/q70y1hc004sa6h8hd4jvg3l8ybwa11r1-sqlite-3.50.1-dev/include -I/nix/store/99mambdfxnpm6rkdjbf1hhgdg87caxa3-zlib-1.3.1-dev/include -I/nix/store/flmcg6dw9xcx7kpngrdxi08hy4q3ls3c-freetype-2.13.3-dev/include -I/nix/store/b6k07i5hpjilwfkmmpvi5p1zsf7zrdfl-bzip2-1.0.8-dev/include -I/nix/store/v35431pqdgjr19lr8qi977kg0v41viyn-brotli-1.1.0-dev/include -I/nix/store/kv0i90h1aiz2l95dkg3nwywsz79nm097-libpng-apng-1.6.47-dev/include -I/nix/store/0c61qn93a48vgdmw8qf61drmcfp4j2c3-harfbuzz-10.2.0-dev/include -I/nix/store/rgx1727i6d65ag6s00r8npinafny208b-graphite2-1.3.14-dev/include -I/nix/store/1bbi36a6x3dxkbg0lavcp7hkgp26kw5r-icu4c-76.1-dev/include -I/nix/store/kgwz02zajkmgdj6p0n75kyy9d4kn0nxv-libjpeg-turbo-3.1.0-dev/include -I/nix/store/xx54vcvjf2084mi23dyg3km1cbfjnkzd-pcre2-10.44-dev/include -I/nix/store/0zv6vqm2bsq0kwavhp06v1hqzkjn9am6-dbus-1.14.10-dev/include -I/nix/store/ic5v8q6y5s1dklcmnih82d3a5jpv0sy2-expat-2.7.1-dev/include -I/nix/store/m9k83ip1yx29xs94sa5x8j70s2vfgj6i-glib-2.84.2-dev/include -I/nix/store/np6q2i2wz1sm47dva3hp7v5n3cjdb5df-libffi-3.4.8-dev/include -I/nix/store/zs5crhr67zp8cxn7dh4mwq08zw3sb31m-gettext-0.22.5/include -I/nix/store/l9a852hs5p852xjwgpxplq5shqdwczfa-glibc-iconv-2.40/include -I/nix/store/cxy5q3kn7aq9dp3bffznb37gzflanfk5-systemd-minimal-libs-257.6-dev/include -I/nix/store/zccpd1jxy4rw0hmdjgj50ahdm4zm8c6w-fontconfig-2.16.2-dev/include -I/nix/store/sqlyy8hdm45y2y37g6qwzh8n9j8a7wbd-libdrm-2.4.124-dev/include -I/nix/store/qyp8pcm3xr5ww1r4rj752zpny6awvbqf-libX11-1.8.12-dev/include -I/nix/store/h2lzzms7vnqv9rv11wynjjd5sfnk0ijx-xorgproto-2024.1/include -I/nix/store/5dkrbiki8nam56qqnxnm4mvbpxa1v4qb-libxcb-1.17.0-dev/include -I/nix/store/0mmlk5fnmnpb3v1lvynkcg6rvcpi2z7w-libXcomposite-0.4.6-dev/include -I/nix/store/v2925r1mj95ipxmb9dz5acmj907x0clg-libXfixes-6.0.1-dev/include -I/nix/store/hfpjvlm361bp8clibvnrh8qgbpvxk4kg-libXext-1.3.6-dev/include -I/nix/store/8lggyvykw4wy2f7747g1nnadcxqgw291-libXau-1.0.12-dev/include -I/nix/store/3jxhqi6l9ngal99j9nz5jkhgk8rlg379-libXi-1.8.2-dev/include -I/nix/store/dbr14hvrwzd3z65ixkyndyhwhgcr4b3f-libXrender-0.9.12-dev/include -I/nix/store/89i9s1n0w6jxsld3ghbryddp5jjshglr-libxkbcommon-1.10.0-dev/include -I/nix/store/pp8l21s0fpzk8g9cj1ff2x7qxcpdz9la-xcb-util-0.4.1-dev/include -I/nix/store/mql2bd177gfwwwy9lsdhzn9f6w242xma-xcb-util-image-0.4.1-dev/include -I/nix/store/2ccsf5yr5wvx4dj7iyqkr2gpp6yqsga3-xcb-util-keysyms-0.4.1-dev/include -I/nix/store/r5i061n0ggb1qlgncmn833alzqkhw10d-xcb-util-renderutil-0.3.10-dev/include -I/nix/store/p5v292wmqg50k7snswdapxn9pwy7qlih-xcb-util-wm-0.4.2-dev/include -I/nix/store/aaf0xc8xw2m8hzijrx5jn6wm8vbykk41-libglvnd-1.7.0-dev/include -I/nix/store/z0184fiizgrshq87pcsr2pkpbkpwympz-qttools-5.15.17-dev/include -I/nix/store/iid4gv1iddp5ynrav91j519xmkdhwnr2-qtdeclarative-5.15.17-dev/include -I/nix/store/y92qykxmrhf0a3nrmwr9nkpk69bbhklv-qtsvg-5.15.17-dev/include -I/nix/store/3vfjzn6i4fj317dh9c3fgc48q8x41bdq-qtwayland-5.15.17-dev/include -I/nix/store/a86k6s8rl5la895vgsnpb6bwsn9k8m4a-libtool-2.5.4/include -I/nix/store/qzhdi9lcqxcr68wsbm2w44vwsc0cyq11-file-5.45-dev/include -I/nix/store/61l1dh2h7g57dfybwi6qimq1d3zzq647-compiler-rt-libc-19.1.7-dev/include -I/nix/store/43z7iyrj0lbj2gx35n5g32ixsdkzrknh-omcompiler-1.18.0/include -I/nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include/c++/14.3.0 -I/nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include/c++/14.3.0/x86_64-unknown-linux-gnu -I/nix/store/3awwcrqv9lpcq553zs2zb7y0mr5niswd-clang-wrapper-19.1.7/resource-root/include -I/nix/store/x4cz3spvw0bwwz5sjsdn2qm4f89rcryn-glibc-2.40-66-dev/include PlotApplication.h -o ../generatedfiles/moc/moc_PlotApplication.cpp
clang++ -c -O2 -w -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_SVG_LIB -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I/nix/store/43z7iyrj0lbj2gx35n5g32ixsdkzrknh-omcompiler-1.18.0/include/omplot/qwt -I/nix/store/43z7iyrj0lbj2gx35n5g32ixsdkzrknh-omcompiler-1.18.0/include/omc/c -I. -I../../qwt/src -I/nix/store/y92qykxmrhf0a3nrmwr9nkpk69bbhklv-qtsvg-5.15.17-dev/include/QtSvg -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtPrintSupport -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtWidgets -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtGui -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtCore -I../generatedfiles/moc -I/nix/store/aaf0xc8xw2m8hzijrx5jn6wm8vbykk41-libglvnd-1.7.0-dev/include -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/mkspecs/linux-clang -o moc_PlotApplication.o ../generatedfiles/moc/moc_PlotApplication.cpp
/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/bin/moc -DQT_NO_DEBUG -DQT_SVG_LIB -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB --include /build/OpenModelica-49be4fa/OMPlot/OMPlot/generatedfiles/moc/moc_predefs.h -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/mkspecs/linux-clang -I/build/OpenModelica-49be4fa/OMPlot/OMPlot/OMPlotGUI -I/nix/store/43z7iyrj0lbj2gx35n5g32ixsdkzrknh-omcompiler-1.18.0/include/omplot/qwt -I/nix/store/43z7iyrj0lbj2gx35n5g32ixsdkzrknh-omcompiler-1.18.0/include/omc/c -I/build/OpenModelica-49be4fa/OMPlot/OMPlot/OMPlotGUI -I/build/OpenModelica-49be4fa/OMPlot/qwt/src -I/nix/store/y92qykxmrhf0a3nrmwr9nkpk69bbhklv-qtsvg-5.15.17-dev/include/QtSvg -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtPrintSupport -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtWidgets -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtGui -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtCore -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include -I/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include -I/nix/store/lxc9mlsw66sxhbv2kys59a2c7rx3np9b-libxslt-1.1.43-dev/include -I/nix/store/k0699a27nkj4c2xn67bjcpfa08nqn9l4-openssl-3.4.1-dev/include -I/nix/store/q70y1hc004sa6h8hd4jvg3l8ybwa11r1-sqlite-3.50.1-dev/include -I/nix/store/99mambdfxnpm6rkdjbf1hhgdg87caxa3-zlib-1.3.1-dev/include -I/nix/store/flmcg6dw9xcx7kpngrdxi08hy4q3ls3c-freetype-2.13.3-dev/include -I/nix/store/b6k07i5hpjilwfkmmpvi5p1zsf7zrdfl-bzip2-1.0.8-dev/include -I/nix/store/v35431pqdgjr19lr8qi977kg0v41viyn-brotli-1.1.0-dev/include -I/nix/store/kv0i90h1aiz2l95dkg3nwywsz79nm097-libpng-apng-1.6.47-dev/include -I/nix/store/0c61qn93a48vgdmw8qf61drmcfp4j2c3-harfbuzz-10.2.0-dev/include -I/nix/store/rgx1727i6d65ag6s00r8npinafny208b-graphite2-1.3.14-dev/include -I/nix/store/1bbi36a6x3dxkbg0lavcp7hkgp26kw5r-icu4c-76.1-dev/include -I/nix/store/kgwz02zajkmgdj6p0n75kyy9d4kn0nxv-libjpeg-turbo-3.1.0-dev/include -I/nix/store/xx54vcvjf2084mi23dyg3km1cbfjnkzd-pcre2-10.44-dev/include -I/nix/store/0zv6vqm2bsq0kwavhp06v1hqzkjn9am6-dbus-1.14.10-dev/include -I/nix/store/ic5v8q6y5s1dklcmnih82d3a5jpv0sy2-expat-2.7.1-dev/include -I/nix/store/m9k83ip1yx29xs94sa5x8j70s2vfgj6i-glib-2.84.2-dev/include -I/nix/store/np6q2i2wz1sm47dva3hp7v5n3cjdb5df-libffi-3.4.8-dev/include -I/nix/store/zs5crhr67zp8cxn7dh4mwq08zw3sb31m-gettext-0.22.5/include -I/nix/store/l9a852hs5p852xjwgpxplq5shqdwczfa-glibc-iconv-2.40/include -I/nix/store/cxy5q3kn7aq9dp3bffznb37gzflanfk5-systemd-minimal-libs-257.6-dev/include -I/nix/store/zccpd1jxy4rw0hmdjgj50ahdm4zm8c6w-fontconfig-2.16.2-dev/include -I/nix/store/sqlyy8hdm45y2y37g6qwzh8n9j8a7wbd-libdrm-2.4.124-dev/include -I/nix/store/qyp8pcm3xr5ww1r4rj752zpny6awvbqf-libX11-1.8.12-dev/include -I/nix/store/h2lzzms7vnqv9rv11wynjjd5sfnk0ijx-xorgproto-2024.1/include -I/nix/store/5dkrbiki8nam56qqnxnm4mvbpxa1v4qb-libxcb-1.17.0-dev/include -I/nix/store/0mmlk5fnmnpb3v1lvynkcg6rvcpi2z7w-libXcomposite-0.4.6-dev/include -I/nix/store/v2925r1mj95ipxmb9dz5acmj907x0clg-libXfixes-6.0.1-dev/include -I/nix/store/hfpjvlm361bp8clibvnrh8qgbpvxk4kg-libXext-1.3.6-dev/include -I/nix/store/8lggyvykw4wy2f7747g1nnadcxqgw291-libXau-1.0.12-dev/include -I/nix/store/3jxhqi6l9ngal99j9nz5jkhgk8rlg379-libXi-1.8.2-dev/include -I/nix/store/dbr14hvrwzd3z65ixkyndyhwhgcr4b3f-libXrender-0.9.12-dev/include -I/nix/store/89i9s1n0w6jxsld3ghbryddp5jjshglr-libxkbcommon-1.10.0-dev/include -I/nix/store/pp8l21s0fpzk8g9cj1ff2x7qxcpdz9la-xcb-util-0.4.1-dev/include -I/nix/store/mql2bd177gfwwwy9lsdhzn9f6w242xma-xcb-util-image-0.4.1-dev/include -I/nix/store/2ccsf5yr5wvx4dj7iyqkr2gpp6yqsga3-xcb-util-keysyms-0.4.1-dev/include -I/nix/store/r5i061n0ggb1qlgncmn833alzqkhw10d-xcb-util-renderutil-0.3.10-dev/include -I/nix/store/p5v292wmqg50k7snswdapxn9pwy7qlih-xcb-util-wm-0.4.2-dev/include -I/nix/store/aaf0xc8xw2m8hzijrx5jn6wm8vbykk41-libglvnd-1.7.0-dev/include -I/nix/store/z0184fiizgrshq87pcsr2pkpbkpwympz-qttools-5.15.17-dev/include -I/nix/store/iid4gv1iddp5ynrav91j519xmkdhwnr2-qtdeclarative-5.15.17-dev/include -I/nix/store/y92qykxmrhf0a3nrmwr9nkpk69bbhklv-qtsvg-5.15.17-dev/include -I/nix/store/3vfjzn6i4fj317dh9c3fgc48q8x41bdq-qtwayland-5.15.17-dev/include -I/nix/store/a86k6s8rl5la895vgsnpb6bwsn9k8m4a-libtool-2.5.4/include -I/nix/store/qzhdi9lcqxcr68wsbm2w44vwsc0cyq11-file-5.45-dev/include -I/nix/store/61l1dh2h7g57dfybwi6qimq1d3zzq647-compiler-rt-libc-19.1.7-dev/include -I/nix/store/43z7iyrj0lbj2gx35n5g32ixsdkzrknh-omcompiler-1.18.0/include -I/nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include/c++/14.3.0 -I/nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include/c++/14.3.0/x86_64-unknown-linux-gnu -I/nix/store/3awwcrqv9lpcq553zs2zb7y0mr5niswd-clang-wrapper-19.1.7/resource-root/include -I/nix/store/x4cz3spvw0bwwz5sjsdn2qm4f89rcryn-glibc-2.40-66-dev/include PlotWindowContainer.h -o ../generatedfiles/moc/moc_PlotWindowContainer.cpp
clang++ -c -O2 -w -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_SVG_LIB -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I/nix/store/43z7iyrj0lbj2gx35n5g32ixsdkzrknh-omcompiler-1.18.0/include/omplot/qwt -I/nix/store/43z7iyrj0lbj2gx35n5g32ixsdkzrknh-omcompiler-1.18.0/include/omc/c -I. -I../../qwt/src -I/nix/store/y92qykxmrhf0a3nrmwr9nkpk69bbhklv-qtsvg-5.15.17-dev/include/QtSvg -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtPrintSupport -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtWidgets -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtGui -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtCore -I../generatedfiles/moc -I/nix/store/aaf0xc8xw2m8hzijrx5jn6wm8vbykk41-libglvnd-1.7.0-dev/include -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/mkspecs/linux-clang -o moc_PlotWindowContainer.o ../generatedfiles/moc/moc_PlotWindowContainer.cpp
/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/bin/moc -DQT_NO_DEBUG -DQT_SVG_LIB -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB --include /build/OpenModelica-49be4fa/OMPlot/OMPlot/generatedfiles/moc/moc_predefs.h -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/mkspecs/linux-clang -I/build/OpenModelica-49be4fa/OMPlot/OMPlot/OMPlotGUI -I/nix/store/43z7iyrj0lbj2gx35n5g32ixsdkzrknh-omcompiler-1.18.0/include/omplot/qwt -I/nix/store/43z7iyrj0lbj2gx35n5g32ixsdkzrknh-omcompiler-1.18.0/include/omc/c -I/build/OpenModelica-49be4fa/OMPlot/OMPlot/OMPlotGUI -I/build/OpenModelica-49be4fa/OMPlot/qwt/src -I/nix/store/y92qykxmrhf0a3nrmwr9nkpk69bbhklv-qtsvg-5.15.17-dev/include/QtSvg -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtPrintSupport -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtWidgets -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtGui -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtCore -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include -I/nix/store/rdnx32wkaz273f643sv1m1hbd5gh56bz-libxml2-2.14.3-dev/include -I/nix/store/lxc9mlsw66sxhbv2kys59a2c7rx3np9b-libxslt-1.1.43-dev/include -I/nix/store/k0699a27nkj4c2xn67bjcpfa08nqn9l4-openssl-3.4.1-dev/include -I/nix/store/q70y1hc004sa6h8hd4jvg3l8ybwa11r1-sqlite-3.50.1-dev/include -I/nix/store/99mambdfxnpm6rkdjbf1hhgdg87caxa3-zlib-1.3.1-dev/include -I/nix/store/flmcg6dw9xcx7kpngrdxi08hy4q3ls3c-freetype-2.13.3-dev/include -I/nix/store/b6k07i5hpjilwfkmmpvi5p1zsf7zrdfl-bzip2-1.0.8-dev/include -I/nix/store/v35431pqdgjr19lr8qi977kg0v41viyn-brotli-1.1.0-dev/include -I/nix/store/kv0i90h1aiz2l95dkg3nwywsz79nm097-libpng-apng-1.6.47-dev/include -I/nix/store/0c61qn93a48vgdmw8qf61drmcfp4j2c3-harfbuzz-10.2.0-dev/include -I/nix/store/rgx1727i6d65ag6s00r8npinafny208b-graphite2-1.3.14-dev/include -I/nix/store/1bbi36a6x3dxkbg0lavcp7hkgp26kw5r-icu4c-76.1-dev/include -I/nix/store/kgwz02zajkmgdj6p0n75kyy9d4kn0nxv-libjpeg-turbo-3.1.0-dev/include -I/nix/store/xx54vcvjf2084mi23dyg3km1cbfjnkzd-pcre2-10.44-dev/include -I/nix/store/0zv6vqm2bsq0kwavhp06v1hqzkjn9am6-dbus-1.14.10-dev/include -I/nix/store/ic5v8q6y5s1dklcmnih82d3a5jpv0sy2-expat-2.7.1-dev/include -I/nix/store/m9k83ip1yx29xs94sa5x8j70s2vfgj6i-glib-2.84.2-dev/include -I/nix/store/np6q2i2wz1sm47dva3hp7v5n3cjdb5df-libffi-3.4.8-dev/include -I/nix/store/zs5crhr67zp8cxn7dh4mwq08zw3sb31m-gettext-0.22.5/include -I/nix/store/l9a852hs5p852xjwgpxplq5shqdwczfa-glibc-iconv-2.40/include -I/nix/store/cxy5q3kn7aq9dp3bffznb37gzflanfk5-systemd-minimal-libs-257.6-dev/include -I/nix/store/zccpd1jxy4rw0hmdjgj50ahdm4zm8c6w-fontconfig-2.16.2-dev/include -I/nix/store/sqlyy8hdm45y2y37g6qwzh8n9j8a7wbd-libdrm-2.4.124-dev/include -I/nix/store/qyp8pcm3xr5ww1r4rj752zpny6awvbqf-libX11-1.8.12-dev/include -I/nix/store/h2lzzms7vnqv9rv11wynjjd5sfnk0ijx-xorgproto-2024.1/include -I/nix/store/5dkrbiki8nam56qqnxnm4mvbpxa1v4qb-libxcb-1.17.0-dev/include -I/nix/store/0mmlk5fnmnpb3v1lvynkcg6rvcpi2z7w-libXcomposite-0.4.6-dev/include -I/nix/store/v2925r1mj95ipxmb9dz5acmj907x0clg-libXfixes-6.0.1-dev/include -I/nix/store/hfpjvlm361bp8clibvnrh8qgbpvxk4kg-libXext-1.3.6-dev/include -I/nix/store/8lggyvykw4wy2f7747g1nnadcxqgw291-libXau-1.0.12-dev/include -I/nix/store/3jxhqi6l9ngal99j9nz5jkhgk8rlg379-libXi-1.8.2-dev/include -I/nix/store/dbr14hvrwzd3z65ixkyndyhwhgcr4b3f-libXrender-0.9.12-dev/include -I/nix/store/89i9s1n0w6jxsld3ghbryddp5jjshglr-libxkbcommon-1.10.0-dev/include -I/nix/store/pp8l21s0fpzk8g9cj1ff2x7qxcpdz9la-xcb-util-0.4.1-dev/include -I/nix/store/mql2bd177gfwwwy9lsdhzn9f6w242xma-xcb-util-image-0.4.1-dev/include -I/nix/store/2ccsf5yr5wvx4dj7iyqkr2gpp6yqsga3-xcb-util-keysyms-0.4.1-dev/include -I/nix/store/r5i061n0ggb1qlgncmn833alzqkhw10d-xcb-util-renderutil-0.3.10-dev/include -I/nix/store/p5v292wmqg50k7snswdapxn9pwy7qlih-xcb-util-wm-0.4.2-dev/include -I/nix/store/aaf0xc8xw2m8hzijrx5jn6wm8vbykk41-libglvnd-1.7.0-dev/include -I/nix/store/z0184fiizgrshq87pcsr2pkpbkpwympz-qttools-5.15.17-dev/include -I/nix/store/iid4gv1iddp5ynrav91j519xmkdhwnr2-qtdeclarative-5.15.17-dev/include -I/nix/store/y92qykxmrhf0a3nrmwr9nkpk69bbhklv-qtsvg-5.15.17-dev/include -I/nix/store/3vfjzn6i4fj317dh9c3fgc48q8x41bdq-qtwayland-5.15.17-dev/include -I/nix/store/a86k6s8rl5la895vgsnpb6bwsn9k8m4a-libtool-2.5.4/include -I/nix/store/qzhdi9lcqxcr68wsbm2w44vwsc0cyq11-file-5.45-dev/include -I/nix/store/61l1dh2h7g57dfybwi6qimq1d3zzq647-compiler-rt-libc-19.1.7-dev/include -I/nix/store/43z7iyrj0lbj2gx35n5g32ixsdkzrknh-omcompiler-1.18.0/include -I/nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include/c++/14.3.0 -I/nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include/c++/14.3.0/x86_64-unknown-linux-gnu -I/nix/store/3awwcrqv9lpcq553zs2zb7y0mr5niswd-clang-wrapper-19.1.7/resource-root/include -I/nix/store/x4cz3spvw0bwwz5sjsdn2qm4f89rcryn-glibc-2.40-66-dev/include PlotMainWindow.h -o ../generatedfiles/moc/moc_PlotMainWindow.cpp
clang++ -c -O2 -w -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_SVG_LIB -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I/nix/store/43z7iyrj0lbj2gx35n5g32ixsdkzrknh-omcompiler-1.18.0/include/omplot/qwt -I/nix/store/43z7iyrj0lbj2gx35n5g32ixsdkzrknh-omcompiler-1.18.0/include/omc/c -I. -I../../qwt/src -I/nix/store/y92qykxmrhf0a3nrmwr9nkpk69bbhklv-qtsvg-5.15.17-dev/include/QtSvg -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtPrintSupport -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtWidgets -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtGui -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/include/QtCore -I../generatedfiles/moc -I/nix/store/aaf0xc8xw2m8hzijrx5jn6wm8vbykk41-libglvnd-1.7.0-dev/include -I/nix/store/vi1g8i1qi7xhfs6a5bvpiw2l3hz38cbd-qtbase-5.15.17-dev/mkspecs/linux-clang -o moc_PlotMainWindow.o ../generatedfiles/moc/moc_PlotMainWindow.cpp
rm -f libOMPlot.so.1.0.0 libOMPlot.so libOMPlot.so.1 libOMPlot.so.1.0
clang++ -ccc-gcc-name g++ -enable-auto-import -Wl,-rpath-link,/nix/store/43z7iyrj0lbj2gx35n5g32ixsdkzrknh-omcompiler-1.18.0/lib/x86_64-linux-gnu/omc -Wl,-rpath,/nix/store/xww84x9wziixfnl1rg92kbapyj95d4q8-qtbase-5.15.17/lib -shared -Wl,-soname,libOMPlot.so.1 -o libOMPlot.so.1.0.0 Plot.o PlotZoomer.o Legend.o PlotPanner.o PlotPicker.o PlotGrid.o PlotCurve.o PlotWindow.o PlotApplication.o PlotWindowContainer.o PlotMainWindow.o ScaleDraw.o qrc_resource_omplot.o moc_OMPlot.o moc_PlotZoomer.o moc_Legend.o moc_PlotPanner.o moc_PlotWindow.o moc_PlotApplication.o moc_PlotWindowContainer.o moc_PlotMainWindow.o  -L/nix/store/3cic5m22knb2y20fb90y0l0r8sw41mdk-libglvnd-1.7.0/lib -L /build/OpenModelica-49be4fa/build/lib/x86_64-linux-gnu/omc -lomqwt -Wl,-z,origin -Wl,-rpath,'$ORIGIN/../lib/x86_64-linux-gnu/omc' -Wl,-rpath,'$ORIGIN/../lib' -Wl,-rpath,'$ORIGIN' /nix/store/96dfhhmhyr9qi3rfggxsk4bsa309vaxw-qtsvg-5.15.17/lib/libQt5Svg.so /nix/store/xww84x9wziixfnl1rg92kbapyj95d4q8-qtbase-5.15.17/lib/libQt5PrintSupport.so /nix/store/xww84x9wziixfnl1rg92kbapyj95d4q8-qtbase-5.15.17/lib/libQt5Widgets.so /nix/store/xww84x9wziixfnl1rg92kbapyj95d4q8-qtbase-5.15.17/lib/libQt5Gui.so /nix/store/xww84x9wziixfnl1rg92kbapyj95d4q8-qtbase-5.15.17/lib/libQt5Core.so -lGL -pthread
clang++: error: unknown argument: '-enable-auto-import'
make[3]: *** [Makefile.lib:242: ../bin/libOMPlot.so.1.0.0] Error 1
make[3]: Leaving directory '/build/OpenModelica-49be4fa/OMPlot/OMPlot/OMPlotGUI'
make[2]: *** [Makefile.unix:38: libOMPlot] Error 2
make[2]: Leaving directory '/build/OpenModelica-49be4fa/OMPlot/OMPlot/OMPlotGUI'
make[1]: *** [Makefile:12: omplot] Error 2
make[1]: Leaving directory '/build/OpenModelica-49be4fa/OMPlot'
make: *** [Makefile:19: omplot.skip] Error 2</pre>

openmodelica.omsimulator
<pre>touch LINUX64/makedepend.tail
make[6]: Leaving directory '/build/OpenModelica-49be4fa/OMSimulator/OMTLMSimulator/common'
clang++ -g -O2 -std=c++11 -fPIC -o LINUX64/omtlmsimulator LINUX64/OMTLMSimulatorMain.o -L../extralibs/pthread/LINUX64/lib -lpthread -LLINUX64 -Wl,-Bdynamic -lomtlmsimulator
/nix/store/z3za8hfc24wb117s50p8b10agjkgm039-binutils-2.44/bin/ld: warning: libxml2.so.2, needed by LINUX64/libomtlmsimulator.so, not found (try using -rpath or -rpath-link)
/nix/store/z3za8hfc24wb117s50p8b10agjkgm039-binutils-2.44/bin/ld: LINUX64/libomtlmsimulator.so: undefined reference to `xmlParseFile@LIBXML2_2.4.30'
/nix/store/z3za8hfc24wb117s50p8b10agjkgm039-binutils-2.44/bin/ld: LINUX64/libomtlmsimulator.so: undefined reference to `xmlCleanupParser@LIBXML2_2.4.30'
/nix/store/z3za8hfc24wb117s50p8b10agjkgm039-binutils-2.44/bin/ld: LINUX64/libomtlmsimulator.so: undefined reference to `xmlFreeDoc@LIBXML2_2.4.30'
/nix/store/z3za8hfc24wb117s50p8b10agjkgm039-binutils-2.44/bin/ld: LINUX64/libomtlmsimulator.so: undefined reference to `xmlDocGetRootElement@LIBXML2_2.4.30'
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[5]: *** [Makefile:154: LINUX64/omtlmsimulator] Error 1
make[5]: Leaving directory '/build/OpenModelica-49be4fa/OMSimulator/OMTLMSimulator/common'
make[4]: *** [Makefile:120: omtlmlib] Error 2
make[4]: Leaving directory '/build/OpenModelica-49be4fa/OMSimulator/OMTLMSimulator/common'
make[3]: *** [Makefile:32: omtlmlib] Error 2
make[3]: Leaving directory '/build/OpenModelica-49be4fa/OMSimulator/OMTLMSimulator'
make[2]: *** [Makefile:162: OMTLMSimulator] Error 2
make[2]: Leaving directory '/build/OpenModelica-49be4fa/OMSimulator'
make[1]: *** [Makefile:134: OMSimulator] Error 2
make[1]: Leaving directory '/build/OpenModelica-49be4fa/OMSimulator'
make: *** [Makefile:33: omsimulator.skip] Error 2</pre>

python313Packages.databricks-connect
<pre>    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/28lakfcxkbvzk09fwil9mjpmz8giwpsr-python3.13-databricks-connect-11.3.40/lib/python3.13/site-packages/pyspark/__init__.py", line 60, in <module>
    from pyspark.broadcast import Broadcast
  File "/nix/store/28lakfcxkbvzk09fwil9mjpmz8giwpsr-python3.13-databricks-connect-11.3.40/lib/python3.13/site-packages/pyspark/broadcast.py", line 38, in <module>
    from typing.io import BinaryIO  # type: ignore[import]
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named 'typing.io'; 'typing' is not a package</pre>
