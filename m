From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: telegram-desktop (after staging-next 2024-09-21 #343421)
Date: Sun, 13 Oct 2024 08:14:16 +0000
Message-ID: <348211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348211
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *X*

### Build log

```
error: builder for '/nix/store/r8jmkr66kqzqpdjd6sys24bmy11jwvv7-telegram-desktop-5.6.1.drv' failed with exit code 1;
       last 25 log lines:
       > In file included from /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtCore/qstring.h:14,
       >                  from /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtCore/qobject.h:11,
       >                  from /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtCore/QObject:1,
       >                  from /build/source/build/cmake/external/kcoreaddons/org.kde.KIOFuse.VFS.h:14,
       >                  from /build/source/build/cmake/external/kcoreaddons/org.kde.KIOFuse.VFS.cpp:12:
       > /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtCore/qchar.h:66:2: error: #error This macro has been removed in Qt 6.8.
       >    66 | #error This macro has been removed in Qt 6.8.
       >       |  ^~~~~
       > [65/1523] Building CXX object cmake/external/kcoreaddons/CMakeFiles/external_kcoreaddons_bundled.dir/__/__/__/Telegram/ThirdParty/kcoreaddons/src/lib/io/kurlmimedata.cpp.o
       > FAILED: cmake/external/kcoreaddons/CMakeFiles/external_kcoreaddons_bundled.dir/__/__/__/Telegram/ThirdParty/kcoreaddons/src/lib/io/kurlmimedata.cpp.o
       > /nix/store/vh9fsdhgxcnab2qk7vdp2palkkn6j3cp-gcc-wrapper-13.3.0/bin/g++ -DACCOUNTS_SERVICE_ICON_DIR=\"/var/lib/AccountsService/icons\" -DHAVE_QTDBUS -DKCOREADDONS_EXPORT="" -DQT_CORE_LIB -DQT_DBUS_LIB -DQT_DEPRECATED_WARNINGS_SINCE=0x051500 -DQT_GUI_LIB -DQT_IMPLICIT_QCHAR_CONSTRUCTION -DQT_NETWORK_LIB -DQT_NO_CAST_FROM_BYTEARRAY -DQT_NO_DEBUG -DQT_NO_KEYWORDS -DQT_OPENGLWIDGETS_LIB -DQT_OPENGL_LIB -DQT_QMLINTEGRATION_LIB -DQT_QMLMETA_LIB -DQT_QMLMODELS_LIB -DQT_QMLWORKERSCRIPT_LIB -DQT_QML_LIB -DQT_QUICKWIDGETS_LIB -DQT_QUICK_LIB -DQT_SVG_LIB -DQT_WAYLANDCOMPOSITOR_LIB -DQT_WIDGETS_LIB -isystem /build/source/Telegram/ThirdParty/kcoreaddons/src/lib/io -isystem /build/source/Telegram/ThirdParty/kcoreaddons/src/lib/util -isystem /build/source/cmake/external/kcoreaddons/headers/public -isystem /build/source/cmake/external/kcoreaddons/headers/private -isystem /build/source/build/cmake/external/kcoreaddons -isystem /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtCore -isystem /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/mkspecs/linux-g++ -isystem /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtCore/6.8.0 -isystem /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtCore/6.8.0/QtCore -isystem /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtGui -isystem /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtGui/6.8.0 -isystem /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtGui/6.8.0/QtGui -isystem /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtOpenGL -isystem /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtWidgets -isystem /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtWidgets/6.8.0 -isystem /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtWidgets/6.8.0/QtWidgets -isystem /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtOpenGLWidgets -isystem /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtNetwork -isystem /nix/store/1h9clfg8d5djlgqahds4k45w3n8s44gl-qtsvg-6.8.0/include/QtSvg -isystem /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtDBus -isystem /nix/store/2biis6mazil27rfn0cg75jz6xg241h3n-qtdeclarative-6.8.0/include/QtQuick -isystem /nix/store/2biis6mazil27rfn0cg75jz6xg241h3n-qtdeclarative-6.8.0/include/QtQml -isystem /nix/store/2biis6mazil27rfn0cg75jz6xg241h3n-qtdeclarative-6.8.0/include/QtQmlIntegration -isystem /nix/store/2biis6mazil27rfn0cg75jz6xg241h3n-qtdeclarative-6.8.0/include/QtQmlMeta -isystem /nix/store/2biis6mazil27rfn0cg75jz6xg241h3n-qtdeclarative-6.8.0/include/QtQmlModels -isystem /nix/store/2biis6mazil27rfn0cg75jz6xg241h3n-qtdeclarative-6.8.0/include/QtQmlWorkerScript -isystem /nix/store/2biis6mazil27rfn0cg75jz6xg241h3n-qtdeclarative-6.8.0/include/QtQuickWidgets -isystem /nix/store/hpbs9nkj2ixz5rzyqrryri9vdxcj7zm5-qtwayland-6.8.0/include/QtWaylandCompositor -O3 -DNDEBUG -std=gnu++20 -fPIC -fno-strict-aliasing -pipe -Wall -Wextra -Wno-unused-parameter -Wno-switch -Wno-maybe-uninitialized -Wno-missing-field-initializers -Wno-sign-compare -Wno-deprecated -MD -MT cmake/external/kcoreaddons/CMakeFiles/external_kcoreaddons_bundled.dir/__/__/__/Telegram/ThirdParty/kcoreaddons/src/lib/io/kurlmimedata.cpp.o -MF cmake/external/kcoreaddons/CMakeFiles/external_kcoreaddons_bundled.dir/__/__/__/Telegram/ThirdParty/kcoreaddons/src/lib/io/kurlmimedata.cpp.o.d -o cmake/external/kcoreaddons/CMakeFiles/external_kcoreaddons_bundled.dir/__/__/__/Telegram/ThirdParty/kcoreaddons/src/lib/io/kurlmimedata.cpp.o -c /build/source/Telegram/ThirdParty/kcoreaddons/src/lib/io/kurlmimedata.cpp
       > In file included from /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtCore/qstring.h:14,
       >                  from /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtCore/qhashfunctions.h:9,
       >                  from /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtCore/qmap.h:8,
       >                  from /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtCore/QMap:1,
       >                  from /build/source/Telegram/ThirdParty/kcoreaddons/src/lib/io/kurlmimedata.h:14,
       >                  from /build/source/Telegram/ThirdParty/kcoreaddons/src/lib/io/kurlmimedata.cpp:10:
       > /nix/store/bgfalfi93kbn8j1wfwz0x0dnk1wx9wdp-qtbase-6.8.0/include/QtCore/qchar.h:66:2: error: #error This macro has been removed in Qt 6.8.
       >    66 | #error This macro has been removed in Qt 6.8.
       >       |  ^~~~~
       > [66/1523] Building CXX object cmake/external/glib/cppgir/CMakeFiles/cppgir.dir/tools/repository.cpp.o
       > [67/1523] Building CXX object cmake/external/glib/cppgir/CMakeFiles/cppgir.dir/tools/cppgir.cpp.o
       > [68/1523] Building CXX object cmake/external/glib/cppgir/CMakeFiles/cppgir.dir/tools/function.cpp.o
       > [69/1523] Building CXX object cmake/external/glib/cppgir/CMakeFiles/cppgir.dir/tools/genns.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/r8jmkr66kqzqpdjd6sys24bmy11jwvv7-telegram-desktop-5.6.1.drv'.
```

### Additional context

I understand the reason and will use version from unstable waiting fix in master

### Notify maintainers

@NickCao 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348211
