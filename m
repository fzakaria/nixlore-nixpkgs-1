From: "9p4" <9p4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: CopyQ
Date: Fri, 18 Apr 2025 16:36:51 +0000
Message-ID: <399790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399790
X-GitHub-Login: 9p4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. `nix build git+https://git.ersei.net/nix-configs.git?ref=trunk&rev=cef483f69988c86f239ba686ae5a9743cfade6aa#homeConfigurations.ersei@possibly-evil.pkgs.copyq`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/295105573

### Relevant log output
```console
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/jk67iq3cf8s806xypifqllr0i7a46103-source
source root is source
Running phase: patchPhase
substituteStream() in derivation CopyQ-9.1.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'shared/com.github.hluk.copyq.desktop.in')
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/doc/copyq -DCMAKE_INSTALL_INFODIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/f0m6caffiykyvsjim9376a3hx2yj2ghj-gcc-wrapper-14.2.1.20250322/bin/strip -DCMAKE_RANLIB=/nix/store/f0m6caffiykyvsjim9376a3hx2yj2ghj-gcc-wrapper-14.2.1.20250322/bin/ranlib -DCMAKE_AR=/nix/store/f0m6caffiykyvsjim9376a3hx2yj2ghj-gcc-wrapper-14.2.1.20250322/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0 -DWITH_QT6=ON -DQT_OPTIONAL_TOOLS_PATH=/nix/store/sxw28a1dc1cbksn2hyrg8g7m5lylr1vb-qttools-6.9.0 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/sxw28a1dc1cbksn2hyrg8g7m5lylr1vb-qttools-6.9.0 -DKDE_INSTALL_EXECROOTDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0 -DKDE_INSTALL_BINDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/bin -DKDE_INSTALL_SBINDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/sbin -DKDE_INSTALL_LIBDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/lib/cmake -DKDE_INSTALL_QTPLUGINDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/lib/qt-6/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/lib/qt-6/plugins -DKDE_INSTALL_QMLDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/lib/qt-6/qml -DKDE_INSTALL_INCLUDEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_SHAREDSTATEDIR=/com -DKDE_INSTALL_DATAROOTDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share -DKDE_INSTALL_DATADIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/kconf_update -DKDE_INSTALL_KAPPTEMPLATESDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/kdevappwizard/templates -DKDE_INSTALL_KFILETEMPLATESDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/kdevfiletemplates/templates -DKDE_INSTALL_KXMLGUIDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/kxmlgui5 -DKDE_INSTALL_KNOTIFYRCDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/knotifications6 -DKDE_INSTALL_ICONDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/appdata -DKDE_INSTALL_QTQCHDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/doc/qch -DKDE_INSTALL_QCHDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/doc/qch -DKDE_INSTALL_MANDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/man -DKDE_INSTALL_INFODIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/etc -DKDE_INSTALL_CONFDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/etc/xdg/autostart -DKDE_INSTALL_LOGGINGCATEGORIESDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/qlogging-categories6 -DKDE_INSTALL_SYSTEMDUNITDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/lib/systemd -DKDE_INSTALL_SYSTEMDUSERUNITDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/systemd/user -DKDE_INSTALL_EXECROOTDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0 -DKDE_INSTALL_BINDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/bin -DKDE_INSTALL_SBINDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/sbin -DKDE_INSTALL_LIBDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/lib/cmake -DKDE_INSTALL_QTPLUGINDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/lib/qt-6/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/lib/qt-6/plugins -DKDE_INSTALL_QMLDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/lib/qt-6/qml -DKDE_INSTALL_INCLUDEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_SHAREDSTATEDIR=/com -DKDE_INSTALL_DATAROOTDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share -DKDE_INSTALL_DATADIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/kconf_update -DKDE_INSTALL_KAPPTEMPLATESDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/kdevappwizard/templates -DKDE_INSTALL_KFILETEMPLATESDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/kdevfiletemplates/templates -DKDE_INSTALL_KXMLGUIDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/kxmlgui5 -DKDE_INSTALL_KNOTIFYRCDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/knotifications6 -DKDE_INSTALL_ICONDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/appdata -DKDE_INSTALL_QTQCHDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/doc/qch -DKDE_INSTALL_QCHDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/doc/qch -DKDE_INSTALL_MANDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/man -DKDE_INSTALL_INFODIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/etc -DKDE_INSTALL_CONFDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/etc/xdg/autostart -DKDE_INSTALL_LOGGINGCATEGORIESDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/qlogging-categories6 -DKDE_INSTALL_SYSTEMDUNITDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/lib/systemd -DKDE_INSTALL_SYSTEMDUSERUNITDIR=/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/systemd/user
-- The C compiler identification is GNU 14.2.1
-- The CXX compiler identification is GNU 14.2.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/f0m6caffiykyvsjim9376a3hx2yj2ghj-gcc-wrapper-14.2.1.20250322/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/f0m6caffiykyvsjim9376a3hx2yj2ghj-gcc-wrapper-14.2.1.20250322/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found OpenGL: /nix/store/sq50878z0rdxwdyjw3fvbgf6wkpcnpcp-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/xwhkngnns6ax8fgl7igdd6pqwkav9n5b-vulkan-headers-1.4.309.0/include
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
-- Building CopyQ version 9.1.0.
-- Found KF6Notifications: /nix/store/4qp77lsqpr6c9d3vghyk9yyc5pvj8dcm-knotifications-6.13.0-dev/lib/cmake/KF6Notifications/KF6NotificationsConfig.cmake (found version "6.13.0")
-- Found KF6StatusNotifierItem: /nix/store/fxa4nww1p8iaknyfqghi6wwpa3iv2xxf-kstatusnotifieritem-6.13.0-dev/lib/cmake/KF6StatusNotifierItem/KF6StatusNotifierItemConfig.cmake (found version "6.13.0")
-- Found KF6: success (found suitable version "6.13.0", minimum required is "5.248.0") found components: Notifications StatusNotifierItem
-- Found X11: /nix/store/i8nr187cpkkhfbm386ixx7s6qfwv16w1-xorgproto-2024.1/include
-- Looking for XOpenDisplay in /nix/store/05jknh3ia462qj4n4b556gkw3vmbg2lj-libX11-1.8.12/lib/libX11.so;/nix/store/6rp66dkklz0avp2a56frplj5bf1vqaa3-libXext-1.3.6/lib/libXext.so
-- Looking for XOpenDisplay in /nix/store/05jknh3ia462qj4n4b556gkw3vmbg2lj-libX11-1.8.12/lib/libX11.so;/nix/store/6rp66dkklz0avp2a56frplj5bf1vqaa3-libXext-1.3.6/lib/libXext.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Building for X11 window system.
-- Found Wayland_Client: /nix/store/57k6cvcg2sl7dazypggn9vv5ip9xdac2-wayland-1.23.1/lib/libwayland-client.so (found version "")
-- Found Wayland: /nix/store/57k6cvcg2sl7dazypggn9vv5ip9xdac2-wayland-1.23.1/lib/libwayland-client.so (found suitable version "1.23.1", minimum required is "1.15") found components: Client
CMake Warning at /nix/store/1sqmw2yb1m5cxy5dd6hg92yrq2jvi1xv-extra-cmake-modules-6.13.0/share/ECM/find-modules/FindWayland.cmake:130 (message):
  Could not find wayland.xml in
Call Stack (most recent call first):
  src/platform/x11/systemclipboard/CMakeLists.txt:2 (find_package)


-- Found Wayland_Server: /nix/store/57k6cvcg2sl7dazypggn9vv5ip9xdac2-wayland-1.23.1/lib/libwayland-server.so (found version "")
-- Found Wayland_Cursor: /nix/store/57k6cvcg2sl7dazypggn9vv5ip9xdac2-wayland-1.23.1/lib/libwayland-cursor.so (found version "")
-- Found Wayland_Egl: /nix/store/57k6cvcg2sl7dazypggn9vv5ip9xdac2-wayland-1.23.1/lib/libwayland-egl.so (found version "")
-- Found Wayland: /nix/store/57k6cvcg2sl7dazypggn9vv5ip9xdac2-wayland-1.23.1/lib/libwayland-client.so;/nix/store/57k6cvcg2sl7dazypggn9vv5ip9xdac2-wayland-1.23.1/lib/libwayland-server.so;/nix/store/57k6cvcg2sl7dazypggn9vv5ip9xdac2-wayland-1.23.1/lib/libwayland-cursor.so;/nix/store/57k6cvcg2sl7dazypggn9vv5ip9xdac2-wayland-1.23.1/lib/libwayland-egl.so (found suitable version "1.23.1", minimum required is "1.15")
CMake Warning at /nix/store/1sqmw2yb1m5cxy5dd6hg92yrq2jvi1xv-extra-cmake-modules-6.13.0/share/ECM/find-modules/FindWayland.cmake:130 (message):
  Could not find wayland.xml in
Call Stack (most recent call first):
  /nix/store/ad4c8nx2lkjs4zq0sj9jdpn7w45v9ccs-cmake-3.31.6/share/cmake-3.31/Modules/CMakeFindDependencyMacro.cmake:76 (find_package)
  /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/lib/cmake/Qt6/QtPublicDependencyHelpers.cmake:36 (find_dependency)
  /nix/store/0xrmw02qnbg2p7x45ibfscdqhd8d84ap-qtwayland-6.9.0/lib/cmake/Qt6WaylandClient/Qt6WaylandClientDependencies.cmake:35 (_qt_internal_find_third_party_dependencies)
  /nix/store/0xrmw02qnbg2p7x45ibfscdqhd8d84ap-qtwayland-6.9.0/lib/cmake/Qt6WaylandClient/Qt6WaylandClientConfig.cmake:43 (include)
  /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/lib/cmake/Qt6/Qt6Config.cmake:212 (find_package)
  src/platform/x11/systemclipboard/CMakeLists.txt:3 (find_package)


-- Found WaylandScanner: /nix/store/h3gl9zbca3ivrgh8abrg49z5ddb102vb-wayland-scanner-1.23.1-bin/bin/wayland-scanner
-- Configuring done (4.5s)
-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j30
[1/288] Generating wayland-wlr-data-control-unstable-v1-client-protocol.h
[2/288] Generating wayland-wlr-data-control-unstable-v1-protocol.c
[3/288] cd /build/source/src && /nix/store/ad4c8nx2lkjs4zq0sj9jdpn7w45v9ccs-cmake-3.31.6/bin/cmake -D INPUT_FILE=/build/source/src/common/version.cpp.in -D OUTPUT_FILE=/build/source/build/src/common/version.cpp -P /build/source/src/version_file.cmake
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
Hint: The project() command has not yet been called.  It sets up system-specific search paths.
[4/288] Generating qwayland-wlr-data-control-unstable-v1.cpp
[5/288] Generating qwayland-wlr-data-control-unstable-v1.h
[6/288] Automatic MOC for target itemnotes
[7/288] Generating ui_itemnotessettings.h
[8/288] Automatic MOC for target itempinned
[9/288] Automatic MOC for target itemfakevim
[10/288] Generating qrc_itemfakevim.cpp
[11/288] Generating ui_itemfakevimsettings.h
[12/288] Automatic MOC for target itemimage
[13/288] Generating ui_itemimagesettings.h
[14/288] Building CXX object plugins/itemfakevim/CMakeFiles/itemfakevim.dir/qrc_itemfakevim.cpp.o
[15/288] Automatic MOC for target itemtext
[16/288] Generating ui_itemtextsettings.h
[17/288] Automatic MOC for target itemsync
[18/288] Generating ui_itemsyncsettings.h
[19/288] Automatic MOC for target itemtags
[20/288] Automatic MOC for target itemencrypted
[21/288] Generating ui_itemtagssettings.h
[22/288] Generating ui_itemencryptedsettings.h
[23/288] Automatic MOC for target systemclipboard
[24/288] Building CXX object plugins/itemnotes/CMakeFiles/itemnotes.dir/__/__/src/common/mimetypes.cpp.o
[25/288] Building CXX object plugins/itemimage/CMakeFiles/itemimage.dir/__/__/src/common/mimetypes.cpp.o
[26/288] Building C object src/platform/x11/systemclipboard/CMakeFiles/systemclipboard.dir/wayland-wlr-data-control-unstable-v1-protocol.c.o
cc1: warning: command-line option '-Wno-old-style-cast' is valid for C++/ObjC++ but not for C
[27/288] Building CXX object plugins/itemfakevim/CMakeFiles/itemfakevim.dir/__/__/src/item/itemwidgetwrapper.cpp.o
[28/288] Building CXX object plugins/itempinned/CMakeFiles/itempinned.dir/__/__/src/item/itemsaverwrapper.cpp.o
[29/288] Building CXX object src/platform/x11/systemclipboard/CMakeFiles/systemclipboard.dir/systemclipboard_autogen/mocs_compilation.cpp.o
[30/288] Building CXX object plugins/itemnotes/CMakeFiles/itemnotes.dir/__/__/src/item/itemwidgetwrapper.cpp.o
[31/288] Building CXX object plugins/itempinned/CMakeFiles/itempinned.dir/__/__/src/item/itemwidgetwrapper.cpp.o
[32/288] Building CXX object plugins/itempinned/CMakeFiles/itempinned.dir/__/__/src/common/command.cpp.o
[33/288] Building CXX object plugins/itempinned/CMakeFiles/itempinned.dir/__/__/src/common/display.cpp.o
[34/288] Building CXX object plugins/itempinned/CMakeFiles/itempinned.dir/__/__/src/gui/screen.cpp.o
[35/288] Building CXX object plugins/itemnotes/CMakeFiles/itemnotes.dir/__/__/src/gui/iconwidget.cpp.o
[36/288] Building CXX object plugins/itemnotes/CMakeFiles/itemnotes.dir/__/__/src/common/textdata.cpp.o
[37/288] Building CXX object plugins/itemnotes/CMakeFiles/itemnotes.dir/__/__/src/gui/iconfont.cpp.o
[38/288] Building CXX object plugins/itemnotes/CMakeFiles/itemnotes.dir/itemnotes_autogen/mocs_compilation.cpp.o
[39/288] Building CXX object plugins/itemimage/CMakeFiles/itemimage.dir/__/__/src/common/temporaryfile.cpp.o
[40/288] Building CXX object plugins/itempinned/CMakeFiles/itempinned.dir/itempinned.cpp.o
FAILED: plugins/itempinned/CMakeFiles/itempinned.dir/itempinned.cpp.o 
/nix/store/f0m6caffiykyvsjim9376a3hx2yj2ghj-gcc-wrapper-14.2.1.20250322/bin/g++ -DCOPYQ_AUTOSTART -DCOPYQ_BASH_COMPLETION_PREFIX=\"/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/bash-completion/completions\" -DCOPYQ_DESKTOP_FILE=\"/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/applications/com.github.hluk.copyq.desktop\" -DCOPYQ_ICON_NAME=\"copyq\" -DCOPYQ_ICON_PREFIX=\"/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/icons/hicolor/scalable/apps/copyq\" -DCOPYQ_PLUGIN_PREFIX=\"/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/lib/copyq/plugins\" -DCOPYQ_THEME_PREFIX=\"/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/copyq/themes\" -DCOPYQ_TRANSLATION_PREFIX=\"/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/copyq/translations\" -DQT_CORE_LIB -DQT_DBUS_LIB -DQT_DEPRECATED_WARNINGS_SINCE=0x051500 -DQT_GUI_LIB -DQT_NO_CAST_TO_ASCII -DQT_NO_DEBUG -DQT_USE_STRINGBUILDER -DQT_WIDGETS_LIB -Ditempinned_EXPORTS -I/build/source/build/plugins/itempinned/itempinned_autogen/include -I/build/source/build/plugins/itempinned -I/build/source/plugins/itempinned/../../src -isystem /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtWidgets -isystem /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore -isystem /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/mkspecs/linux-g++ -isystem /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtGui -Wno-long-long -O3 -DNDEBUG -std=gnu++17 -fPIC -fPIC -MD -MT plugins/itempinned/CMakeFiles/itempinned.dir/itempinned.cpp.o -MF plugins/itempinned/CMakeFiles/itempinned.dir/itempinned.cpp.o.d -o plugins/itempinned/CMakeFiles/itempinned.dir/itempinned.cpp.o -c /build/source/plugins/itempinned/itempinned.cpp
/build/source/plugins/itempinned/itempinned.cpp: In function 'Command {anonymous}::dummyPinCommand()':
/build/source/plugins/itempinned/itempinned.cpp:35:41: error: no matching function for call to 'QChar::QChar(IconId)'
   35 |     c.icon = QString(QChar(IconThumbtack));
      |                                         ^
In file included from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:14,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qhashfunctions.h:9,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qlist.h:11,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstringlist.h:5,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/QStringList:1,
                 from /build/source/plugins/itempinned/../../src/tests/testinterface.h:9,
                 from /build/source/plugins/itempinned/../../src/item/itemwidget.h:6,
                 from /build/source/plugins/itempinned/../../src/item/itemwidgetwrapper.h:4,
                 from /build/source/plugins/itempinned/itempinned.h:7,
                 from /build/source/plugins/itempinned/itempinned.cpp:3:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:149:43: note: candidate: 'template<class Char, typename std::enable_if<std::is_same<Char, unsigned char>::value, bool>::type <anonymous> > constexpr QChar::QChar(Char)'
  149 |     QT_ASCII_CAST_WARN constexpr explicit QChar(const Char c) noexcept : ucs(c) { }
      |                                           ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:149:43: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:148:66: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  148 |     template <typename Char, if_explicit_ascii_warn_char<Char> = true>
      |                                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:143:45: note: candidate: 'template<class Char, typename std::enable_if<std::is_same<Char, char>::value, bool>::type <anonymous> > constexpr QChar::QChar(Char)'
  143 |     QT_ASCII_CAST_WARN constexpr Q_IMPLICIT QChar(const Char ch) noexcept : ucs(uchar(ch)) {}
      |                                             ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:143:45: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:142:66: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  142 |     template <typename Char, if_implicit_ascii_warn_char<Char> = true>
      |                                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:134:24: note: candidate: 'template<class Char, typename std::enable_if<std::disjunction<std::is_same<Char, char32_t>, std::conjunction<std::is_same<Char, wchar_t>, std::integral_constant<bool, true> >, std::is_same<Char, int>, std::is_same<Char, unsigned int> >::value, bool>::type <anonymous> > constexpr QChar::QChar(Char)'
  134 |     constexpr explicit QChar(const Char ch) noexcept
      |                        ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:134:24: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:133:66: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  133 |     template <typename Char, if_explicit_conversion_char<Char> = true>
      |                                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:132:26: note: candidate: 'template<class Char, typename std::enable_if<std::disjunction<std::is_same<Char, short unsigned int>, std::is_same<Char, short int>, std::is_same<Char, QChar::SpecialCharacter>, std::is_same<Char, QLatin1Char>, std::conjunction<std::is_same<Char, wchar_t>, std::negation<std::integral_constant<bool, true> > >, std::is_same<Char, char16_t> >::value, bool>::type <anonymous> > constexpr QChar::QChar(Char)'
  132 |     constexpr Q_IMPLICIT QChar(const Char ch) noexcept : ucs(char16_t(ch)) {}
      |                          ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:132:26: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:131:66: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  131 |     template <typename Char, if_implicit_conversion_char<Char> = true>
      |                                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:119:24: note: candidate: 'constexpr QChar::QChar(uchar, uchar)'
  119 |     constexpr explicit QChar(uchar c, uchar r) noexcept : ucs(char16_t((r << 8) | c)) {}
      |                        ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:119:24: note:   candidate expects 2 arguments, 1 provided
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:115:26: note: candidate: 'constexpr QChar::QChar()'
  115 |     constexpr Q_IMPLICIT QChar() noexcept : ucs(0) {}
      |                          ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:115:26: note:   candidate expects 0 arguments, 1 provided
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:48:31: note: candidate: 'constexpr QChar::QChar(const QChar&)'
   48 | class QT6_ONLY(Q_CORE_EXPORT) QChar {
      |                               ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:48:31: note:   no known conversion for argument 1 from 'IconId' to 'const QChar&'
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:48:31: note: candidate: 'constexpr QChar::QChar(QChar&&)'
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:48:31: note:   no known conversion for argument 1 from 'IconId' to 'QChar&&'
[41/288] Building CXX object plugins/itemfakevim/CMakeFiles/itemfakevim.dir/itemfakevim_autogen/mocs_compilation.cpp.o
[42/288] Building CXX object plugins/itempinned/CMakeFiles/itempinned.dir/itempinned_autogen/mocs_compilation.cpp.o
[43/288] Building CXX object src/platform/x11/systemclipboard/CMakeFiles/systemclipboard.dir/qwayland-wlr-data-control-unstable-v1.cpp.o
[44/288] Building CXX object plugins/itemencrypted/CMakeFiles/itemencrypted.dir/itemencrypted_autogen/mocs_compilation.cpp.o
[45/288] Building CXX object plugins/itemimage/CMakeFiles/itemimage.dir/__/__/src/common/log.cpp.o
[46/288] Building CXX object plugins/itemencrypted/CMakeFiles/itemencrypted.dir/__/__/src/common/mimetypes.cpp.o
[47/288] Building CXX object plugins/itemimage/CMakeFiles/itemimage.dir/__/__/src/item/itemeditor.cpp.o
[48/288] Building CXX object plugins/itemfakevim/CMakeFiles/itemfakevim.dir/__/__/src/item/itemwidget.cpp.o
[49/288] Building CXX object plugins/itemimage/CMakeFiles/itemimage.dir/itemimage_autogen/mocs_compilation.cpp.o
[50/288] Building CXX object plugins/itemnotes/CMakeFiles/itemnotes.dir/__/__/src/item/itemwidget.cpp.o
[51/288] Building CXX object plugins/itemnotes/CMakeFiles/itemnotes.dir/itemnotes.cpp.o
[52/288] Building CXX object plugins/itemencrypted/CMakeFiles/itemencrypted.dir/__/__/src/common/shortcuts.cpp.o
[53/288] Building CXX object plugins/itemimage/CMakeFiles/itemimage.dir/__/__/src/common/action.cpp.o
[54/288] Building CXX object plugins/itempinned/CMakeFiles/itempinned.dir/__/__/src/item/itemwidget.cpp.o
[55/288] Building CXX object plugins/itemfakevim/CMakeFiles/itemfakevim.dir/fakevim/fakevimactions.cpp.o
[56/288] Building CXX object plugins/itemfakevim/CMakeFiles/itemfakevim.dir/fakevim/fakevimhandler.cpp.o
FAILED: plugins/itemfakevim/CMakeFiles/itemfakevim.dir/fakevim/fakevimhandler.cpp.o 
/nix/store/f0m6caffiykyvsjim9376a3hx2yj2ghj-gcc-wrapper-14.2.1.20250322/bin/g++ -DCOPYQ_AUTOSTART -DCOPYQ_BASH_COMPLETION_PREFIX=\"/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/bash-completion/completions\" -DCOPYQ_DESKTOP_FILE=\"/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/applications/com.github.hluk.copyq.desktop\" -DCOPYQ_ICON_NAME=\"copyq\" -DCOPYQ_ICON_PREFIX=\"/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/icons/hicolor/scalable/apps/copyq\" -DCOPYQ_PLUGIN_PREFIX=\"/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/lib/copyq/plugins\" -DCOPYQ_THEME_PREFIX=\"/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/copyq/themes\" -DCOPYQ_TRANSLATION_PREFIX=\"/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/copyq/translations\" -DDEBUG_KEY=0 -DDEBUG_UNDO=0 -DQT_CORE_LIB -DQT_DBUS_LIB -DQT_DEPRECATED_WARNINGS_SINCE=0x051500 -DQT_GUI_LIB -DQT_NO_CAST_TO_ASCII -DQT_NO_DEBUG -DQT_RESTRICTED_CAST_FROM_ASCII -DQT_USE_STRINGBUILDER -DQT_WIDGETS_LIB -Ditemfakevim_EXPORTS -I/build/source/build/plugins/itemfakevim/itemfakevim_autogen/include -I/build/source/build/plugins/itemfakevim -I/build/source/plugins/itemfakevim/../../src -isystem /build/source/plugins/itemfakevim/fakevim -isystem /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtWidgets -isystem /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore -isystem /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/mkspecs/linux-g++ -isystem /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtGui -Wno-long-long -O3 -DNDEBUG -std=gnu++17 -fPIC -fPIC -MD -MT plugins/itemfakevim/CMakeFiles/itemfakevim.dir/fakevim/fakevimhandler.cpp.o -MF plugins/itemfakevim/CMakeFiles/itemfakevim.dir/fakevim/fakevimhandler.cpp.o.d -o plugins/itemfakevim/CMakeFiles/itemfakevim.dir/fakevim/fakevimhandler.cpp.o -c /build/source/plugins/itemfakevim/fakevim/fakevimhandler.cpp
/build/source/plugins/itemfakevim/fakevim/fakevimhandler.cpp: In function 'QString FakeVim::Internal::quoteUnprintable(const QString&)':
/build/source/plugins/itemfakevim/fakevim/fakevimhandler.cpp:1036:40: error: no matching function for call to 'QString::arg(char16_t, int, int, QLatin1Char)'
 1036 |             res += QString("\\x%1").arg(c.unicode(), 2, 16, QLatin1Char('0'));
      |                    ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qobject.h:11,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/QObject:1,
                 from /build/source/plugins/itemfakevim/fakevim/fakevimhandler.h:12,
                 from /build/source/plugins/itemfakevim/fakevim/fakevimhandler.cpp:34:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:316:27: note: candidate: 'template<class T, typename std::enable_if<conjunction_v<std::disjunction<std::is_convertible<T, long long unsigned int>, std::is_convertible<T, long long int> >, std::negation<std::disjunction<std::is_same<typename std::remove_cv<typename std::remove_reference<_Tp>::type>::type, _Float16>, std::is_same<typename std::remove_cv<typename std::remove_reference<_Tp>::type>::type, qfloat16>, std::is_floating_point<_Tp> > >, std::negation<std::conjunction<std::negation<QtPrivate::treat_as_integral_arg<typename std::remove_cv< <template-parameter-1-1> >::type> >, std::is_convertible<T, QAnyStringView> > > >, bool>::type <anonymous> > QString QString::arg(T, int, int, QChar) const'
  316 |     [[nodiscard]] QString arg(T a, int fieldWidth = 0, int base = 10,
      |                           ^~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:316:27: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:315:53: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  315 |     template <typename T, if_integral_non_char<T> = true>
      |                                                     ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:331:27: note: candidate: 'template<class T, typename std::enable_if<std::disjunction<std::is_same<typename std::remove_cv<typename std::remove_reference<_Tp>::type>::type, _Float16>, std::is_same<typename std::remove_cv<typename std::remove_reference<_Tp>::type>::type, qfloat16>, std::is_floating_point<_Tp> >::value, bool>::type <anonymous> > QString QString::arg(T, int, char, int, QChar) const'
  331 |     [[nodiscard]] QString arg(T a, int fieldWidth = 0, char format = 'g', int precision = -1,
      |                           ^~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:331:27: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:330:50: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  330 |     template <typename T, if_floating_point<T> = true>
      |                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:336:27: note: candidate: 'template<class T, typename std::enable_if<std::conjunction<std::negation<QtPrivate::treat_as_integral_arg<typename std::remove_cv< <template-parameter-1-1> >::type> >, std::is_convertible<T, QAnyStringView> >::value, bool>::type <anonymous> > QString QString::arg(const T&, int, QChar) const'
  336 |     [[nodiscard]] QString arg(const T &a, int fieldWidth = 0, QChar fillChar = u' ') const
      |                           ^~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:336:27: note:   candidate expects 3 arguments, 4 provided
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:356:5: note: candidate: 'template<class ... Args> typename std::enable_if<((sizeof... (Args) >= 2) && conjunction_v<std::conjunction<std::negation<QtPrivate::treat_as_integral_arg<typename std::remove_cv<Args>::type> >, std::is_convertible<Args, QAnyStringView> >...>), QString>::type QString::arg(Args&& ...) const'
  356 |     arg(Args &&...args) const
      |     ^~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:356:5: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h: In substitution of 'template<class ... Args> typename std::enable_if<((sizeof... (Args) >= 2) && conjunction_v<std::conjunction<std::negation<QtPrivate::treat_as_integral_arg<typename std::remove_cv<Args>::type> >, std::is_convertible<Args, QAnyStringView> >...>), QString>::type QString::arg(Args&& ...) const [with Args = {char16_t, int, int, QLatin1Char}]':
/build/source/plugins/itemfakevim/fakevim/fakevimhandler.cpp:1036:40:   required from here
 1036 |             res += QString("\\x%1").arg(c.unicode(), 2, 16, QLatin1Char('0'));
      |                    ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:356:5: error: no type named 'type' in 'struct std::enable_if<false, QString>'
  356 |     arg(Args &&...args) const
      |     ^~~
[57/288] Building CXX object plugins/itemencrypted/CMakeFiles/itemencrypted.dir/__/__/src/common/textdata.cpp.o
[58/288] Building CXX object plugins/itemencrypted/CMakeFiles/itemencrypted.dir/__/__/src/common/command.cpp.o
[59/288] Building CXX object plugins/itemencrypted/CMakeFiles/itemencrypted.dir/__/__/src/gui/screen.cpp.o
[60/288] Building CXX object plugins/itemencrypted/CMakeFiles/itemencrypted.dir/__/__/src/gui/iconwidget.cpp.o
[61/288] Building CXX object plugins/itemencrypted/CMakeFiles/itemencrypted.dir/__/__/src/gui/iconfont.cpp.o
[62/288] Building CXX object plugins/itemfakevim/CMakeFiles/itemfakevim.dir/itemfakevim.cpp.o
[63/288] Building CXX object plugins/itemencrypted/CMakeFiles/itemencrypted.dir/__/__/src/common/log.cpp.o
[64/288] Building CXX object plugins/itemencrypted/CMakeFiles/itemencrypted.dir/__/__/src/common/config.cpp.o
[65/288] Building CXX object plugins/itemencrypted/CMakeFiles/itemencrypted.dir/__/__/src/item/serialize.cpp.o
[66/288] Building CXX object src/platform/x11/systemclipboard/CMakeFiles/systemclipboard.dir/waylandclipboard.cpp.o
[67/288] Building CXX object plugins/itemencrypted/CMakeFiles/itemencrypted.dir/__/__/src/item/itemwidget.cpp.o
[68/288] Building CXX object plugins/itemimage/CMakeFiles/itemimage.dir/__/__/src/item/itemwidget.cpp.o
[69/288] Building CXX object plugins/itemencrypted/CMakeFiles/itemencrypted.dir/itemencrypted.cpp.o
FAILED: plugins/itemencrypted/CMakeFiles/itemencrypted.dir/itemencrypted.cpp.o 
/nix/store/f0m6caffiykyvsjim9376a3hx2yj2ghj-gcc-wrapper-14.2.1.20250322/bin/g++ -DCOPYQ_AUTOSTART -DCOPYQ_BASH_COMPLETION_PREFIX=\"/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/bash-completion/completions\" -DCOPYQ_DESKTOP_FILE=\"/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/applications/com.github.hluk.copyq.desktop\" -DCOPYQ_ICON_NAME=\"copyq\" -DCOPYQ_ICON_PREFIX=\"/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/icons/hicolor/scalable/apps/copyq\" -DCOPYQ_PLUGIN_PREFIX=\"/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/lib/copyq/plugins\" -DCOPYQ_THEME_PREFIX=\"/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/copyq/themes\" -DCOPYQ_TRANSLATION_PREFIX=\"/nix/store/l522x0gbcrbcxalbaaz3g1lk2k0w607d-CopyQ-9.1.0/share/copyq/translations\" -DQT_CORE_LIB -DQT_DBUS_LIB -DQT_DEPRECATED_WARNINGS_SINCE=0x051500 -DQT_GUI_LIB -DQT_NO_CAST_TO_ASCII -DQT_NO_DEBUG -DQT_USE_STRINGBUILDER -DQT_WIDGETS_LIB -Ditemencrypted_EXPORTS -I/build/source/build/plugins/itemencrypted/itemencrypted_autogen/include -I/build/source/build/plugins/itemencrypted -I/build/source/plugins/itemencrypted/../../src -isystem /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtWidgets -isystem /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore -isystem /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/mkspecs/linux-g++ -isystem /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtGui -Wno-long-long -O3 -DNDEBUG -std=gnu++17 -fPIC -fPIC -MD -MT plugins/itemencrypted/CMakeFiles/itemencrypted.dir/itemencrypted.cpp.o -MF plugins/itemencrypted/CMakeFiles/itemencrypted.dir/itemencrypted.cpp.o.d -o plugins/itemencrypted/CMakeFiles/itemencrypted.dir/itemencrypted.cpp.o -c /build/source/plugins/itemencrypted/itemencrypted.cpp
/build/source/plugins/itemencrypted/itemencrypted.cpp: In member function 'virtual QVector<Command> ItemEncryptedLoader::commands() const':
/build/source/plugins/itemencrypted/itemencrypted.cpp:862:36: error: no matching function for call to 'QChar::QChar(IconId)'
  862 |     c.icon = QString(QChar(IconLock));
      |                                    ^
In file included from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstring.h:14,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qhashfunctions.h:9,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qlist.h:11,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qstringlist.h:5,
                 from /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/QStringList:1,
                 from /build/source/plugins/itemencrypted/../../src/tests/testinterface.h:9,
                 from /build/source/plugins/itemencrypted/../../src/item/itemwidget.h:6,
                 from /build/source/plugins/itemencrypted/itemencrypted.h:6,
                 from /build/source/plugins/itemencrypted/itemencrypted.cpp:3:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:149:43: note: candidate: 'template<class Char, typename std::enable_if<std::is_same<Char, unsigned char>::value, bool>::type <anonymous> > constexpr QChar::QChar(Char)'
  149 |     QT_ASCII_CAST_WARN constexpr explicit QChar(const Char c) noexcept : ucs(c) { }
      |                                           ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:149:43: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:148:66: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  148 |     template <typename Char, if_explicit_ascii_warn_char<Char> = true>
      |                                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:143:45: note: candidate: 'template<class Char, typename std::enable_if<std::is_same<Char, char>::value, bool>::type <anonymous> > constexpr QChar::QChar(Char)'
  143 |     QT_ASCII_CAST_WARN constexpr Q_IMPLICIT QChar(const Char ch) noexcept : ucs(uchar(ch)) {}
      |                                             ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:143:45: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:142:66: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  142 |     template <typename Char, if_implicit_ascii_warn_char<Char> = true>
      |                                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:134:24: note: candidate: 'template<class Char, typename std::enable_if<std::disjunction<std::is_same<Char, char32_t>, std::conjunction<std::is_same<Char, wchar_t>, std::integral_constant<bool, true> >, std::is_same<Char, int>, std::is_same<Char, unsigned int> >::value, bool>::type <anonymous> > constexpr QChar::QChar(Char)'
  134 |     constexpr explicit QChar(const Char ch) noexcept
      |                        ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:134:24: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:133:66: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  133 |     template <typename Char, if_explicit_conversion_char<Char> = true>
      |                                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:132:26: note: candidate: 'template<class Char, typename std::enable_if<std::disjunction<std::is_same<Char, short unsigned int>, std::is_same<Char, short int>, std::is_same<Char, QChar::SpecialCharacter>, std::is_same<Char, QLatin1Char>, std::conjunction<std::is_same<Char, wchar_t>, std::negation<std::integral_constant<bool, true> > >, std::is_same<Char, char16_t> >::value, bool>::type <anonymous> > constexpr QChar::QChar(Char)'
  132 |     constexpr Q_IMPLICIT QChar(const Char ch) noexcept : ucs(char16_t(ch)) {}
      |                          ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:132:26: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:131:66: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  131 |     template <typename Char, if_implicit_conversion_char<Char> = true>
      |                                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:119:24: note: candidate: 'constexpr QChar::QChar(uchar, uchar)'
  119 |     constexpr explicit QChar(uchar c, uchar r) noexcept : ucs(char16_t((r << 8) | c)) {}
      |                        ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:119:24: note:   candidate expects 2 arguments, 1 provided
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:115:26: note: candidate: 'constexpr QChar::QChar()'
  115 |     constexpr Q_IMPLICIT QChar() noexcept : ucs(0) {}
      |                          ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:115:26: note:   candidate expects 0 arguments, 1 provided
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:48:31: note: candidate: 'constexpr QChar::QChar(const QChar&)'
   48 | class QT6_ONLY(Q_CORE_EXPORT) QChar {
      |                               ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:48:31: note:   no known conversion for argument 1 from 'IconId' to 'const QChar&'
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:48:31: note: candidate: 'constexpr QChar::QChar(QChar&&)'
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:48:31: note:   no known conversion for argument 1 from 'IconId' to 'QChar&&'
/build/source/plugins/itemencrypted/itemencrypted.cpp:873:38: error: no matching function for call to 'QChar::QChar(IconId)'
  873 |     c.icon = QString(QChar(IconUnlock));
      |                                      ^
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:149:43: note: candidate: 'template<class Char, typename std::enable_if<std::is_same<Char, unsigned char>::value, bool>::type <anonymous> > constexpr QChar::QChar(Char)'
  149 |     QT_ASCII_CAST_WARN constexpr explicit QChar(const Char c) noexcept : ucs(c) { }
      |                                           ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:149:43: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:148:66: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  148 |     template <typename Char, if_explicit_ascii_warn_char<Char> = true>
      |                                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:143:45: note: candidate: 'template<class Char, typename std::enable_if<std::is_same<Char, char>::value, bool>::type <anonymous> > constexpr QChar::QChar(Char)'
  143 |     QT_ASCII_CAST_WARN constexpr Q_IMPLICIT QChar(const Char ch) noexcept : ucs(uchar(ch)) {}
      |                                             ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:143:45: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:142:66: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  142 |     template <typename Char, if_implicit_ascii_warn_char<Char> = true>
      |                                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:134:24: note: candidate: 'template<class Char, typename std::enable_if<std::disjunction<std::is_same<Char, char32_t>, std::conjunction<std::is_same<Char, wchar_t>, std::integral_constant<bool, true> >, std::is_same<Char, int>, std::is_same<Char, unsigned int> >::value, bool>::type <anonymous> > constexpr QChar::QChar(Char)'
  134 |     constexpr explicit QChar(const Char ch) noexcept
      |                        ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:134:24: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:133:66: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  133 |     template <typename Char, if_explicit_conversion_char<Char> = true>
      |                                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:132:26: note: candidate: 'template<class Char, typename std::enable_if<std::disjunction<std::is_same<Char, short unsigned int>, std::is_same<Char, short int>, std::is_same<Char, QChar::SpecialCharacter>, std::is_same<Char, QLatin1Char>, std::conjunction<std::is_same<Char, wchar_t>, std::negation<std::integral_constant<bool, true> > >, std::is_same<Char, char16_t> >::value, bool>::type <anonymous> > constexpr QChar::QChar(Char)'
  132 |     constexpr Q_IMPLICIT QChar(const Char ch) noexcept : ucs(char16_t(ch)) {}
      |                          ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:132:26: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:131:66: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  131 |     template <typename Char, if_implicit_conversion_char<Char> = true>
      |                                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:119:24: note: candidate: 'constexpr QChar::QChar(uchar, uchar)'
  119 |     constexpr explicit QChar(uchar c, uchar r) noexcept : ucs(char16_t((r << 8) | c)) {}
      |                        ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:119:24: note:   candidate expects 2 arguments, 1 provided
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:115:26: note: candidate: 'constexpr QChar::QChar()'
  115 |     constexpr Q_IMPLICIT QChar() noexcept : ucs(0) {}
      |                          ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:115:26: note:   candidate expects 0 arguments, 1 provided
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:48:31: note: candidate: 'constexpr QChar::QChar(const QChar&)'
   48 | class QT6_ONLY(Q_CORE_EXPORT) QChar {
      |                               ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:48:31: note:   no known conversion for argument 1 from 'IconId' to 'const QChar&'
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:48:31: note: candidate: 'constexpr QChar::QChar(QChar&&)'
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:48:31: note:   no known conversion for argument 1 from 'IconId' to 'QChar&&'
/build/source/plugins/itemencrypted/itemencrypted.cpp:884:45: error: no matching function for call to 'QChar::QChar(IconId)'
  884 |     c.icon = QString(QChar(IconUnlockKeyhole));
      |                                             ^
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:149:43: note: candidate: 'template<class Char, typename std::enable_if<std::is_same<Char, unsigned char>::value, bool>::type <anonymous> > constexpr QChar::QChar(Char)'
  149 |     QT_ASCII_CAST_WARN constexpr explicit QChar(const Char c) noexcept : ucs(c) { }
      |                                           ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:149:43: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:148:66: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  148 |     template <typename Char, if_explicit_ascii_warn_char<Char> = true>
      |                                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:143:45: note: candidate: 'template<class Char, typename std::enable_if<std::is_same<Char, char>::value, bool>::type <anonymous> > constexpr QChar::QChar(Char)'
  143 |     QT_ASCII_CAST_WARN constexpr Q_IMPLICIT QChar(const Char ch) noexcept : ucs(uchar(ch)) {}
      |                                             ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:143:45: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:142:66: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  142 |     template <typename Char, if_implicit_ascii_warn_char<Char> = true>
      |                                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:134:24: note: candidate: 'template<class Char, typename std::enable_if<std::disjunction<std::is_same<Char, char32_t>, std::conjunction<std::is_same<Char, wchar_t>, std::integral_constant<bool, true> >, std::is_same<Char, int>, std::is_same<Char, unsigned int> >::value, bool>::type <anonymous> > constexpr QChar::QChar(Char)'
  134 |     constexpr explicit QChar(const Char ch) noexcept
      |                        ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:134:24: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:133:66: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  133 |     template <typename Char, if_explicit_conversion_char<Char> = true>
      |                                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:132:26: note: candidate: 'template<class Char, typename std::enable_if<std::disjunction<std::is_same<Char, short unsigned int>, std::is_same<Char, short int>, std::is_same<Char, QChar::SpecialCharacter>, std::is_same<Char, QLatin1Char>, std::conjunction<std::is_same<Char, wchar_t>, std::negation<std::integral_constant<bool, true> > >, std::is_same<Char, char16_t> >::value, bool>::type <anonymous> > constexpr QChar::QChar(Char)'
  132 |     constexpr Q_IMPLICIT QChar(const Char ch) noexcept : ucs(char16_t(ch)) {}
      |                          ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:132:26: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:131:66: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  131 |     template <typename Char, if_implicit_conversion_char<Char> = true>
      |                                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:119:24: note: candidate: 'constexpr QChar::QChar(uchar, uchar)'
  119 |     constexpr explicit QChar(uchar c, uchar r) noexcept : ucs(char16_t((r << 8) | c)) {}
      |                        ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:119:24: note:   candidate expects 2 arguments, 1 provided
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:115:26: note: candidate: 'constexpr QChar::QChar()'
  115 |     constexpr Q_IMPLICIT QChar() noexcept : ucs(0) {}
      |                          ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:115:26: note:   candidate expects 0 arguments, 1 provided
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:48:31: note: candidate: 'constexpr QChar::QChar(const QChar&)'
   48 | class QT6_ONLY(Q_CORE_EXPORT) QChar {
      |                               ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:48:31: note:   no known conversion for argument 1 from 'IconId' to 'const QChar&'
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:48:31: note: candidate: 'constexpr QChar::QChar(QChar&&)'
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:48:31: note:   no known conversion for argument 1 from 'IconId' to 'QChar&&'
/build/source/plugins/itemencrypted/itemencrypted.cpp:894:45: error: no matching function for call to 'QChar::QChar(IconId)'
  894 |     c.icon = QString(QChar(IconUnlockKeyhole));
      |                                             ^
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:149:43: note: candidate: 'template<class Char, typename std::enable_if<std::is_same<Char, unsigned char>::value, bool>::type <anonymous> > constexpr QChar::QChar(Char)'
  149 |     QT_ASCII_CAST_WARN constexpr explicit QChar(const Char c) noexcept : ucs(c) { }
      |                                           ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:149:43: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:148:66: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  148 |     template <typename Char, if_explicit_ascii_warn_char<Char> = true>
      |                                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:143:45: note: candidate: 'template<class Char, typename std::enable_if<std::is_same<Char, char>::value, bool>::type <anonymous> > constexpr QChar::QChar(Char)'
  143 |     QT_ASCII_CAST_WARN constexpr Q_IMPLICIT QChar(const Char ch) noexcept : ucs(uchar(ch)) {}
      |                                             ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:143:45: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:142:66: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  142 |     template <typename Char, if_implicit_ascii_warn_char<Char> = true>
      |                                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:134:24: note: candidate: 'template<class Char, typename std::enable_if<std::disjunction<std::is_same<Char, char32_t>, std::conjunction<std::is_same<Char, wchar_t>, std::integral_constant<bool, true> >, std::is_same<Char, int>, std::is_same<Char, unsigned int> >::value, bool>::type <anonymous> > constexpr QChar::QChar(Char)'
  134 |     constexpr explicit QChar(const Char ch) noexcept
      |                        ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:134:24: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:133:66: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  133 |     template <typename Char, if_explicit_conversion_char<Char> = true>
      |                                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:132:26: note: candidate: 'template<class Char, typename std::enable_if<std::disjunction<std::is_same<Char, short unsigned int>, std::is_same<Char, short int>, std::is_same<Char, QChar::SpecialCharacter>, std::is_same<Char, QLatin1Char>, std::conjunction<std::is_same<Char, wchar_t>, std::negation<std::integral_constant<bool, true> > >, std::is_same<Char, char16_t> >::value, bool>::type <anonymous> > constexpr QChar::QChar(Char)'
  132 |     constexpr Q_IMPLICIT QChar(const Char ch) noexcept : ucs(char16_t(ch)) {}
      |                          ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:132:26: note:   template argument deduction/substitution failed:
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:131:66: error: no type named 'type' in 'struct std::enable_if<false, bool>'
  131 |     template <typename Char, if_implicit_conversion_char<Char> = true>
      |                                                                  ^~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:119:24: note: candidate: 'constexpr QChar::QChar(uchar, uchar)'
  119 |     constexpr explicit QChar(uchar c, uchar r) noexcept : ucs(char16_t((r << 8) | c)) {}
      |                        ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:119:24: note:   candidate expects 2 arguments, 1 provided
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:115:26: note: candidate: 'constexpr QChar::QChar()'
  115 |     constexpr Q_IMPLICIT QChar() noexcept : ucs(0) {}
      |                          ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:115:26: note:   candidate expects 0 arguments, 1 provided
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:48:31: note: candidate: 'constexpr QChar::QChar(const QChar&)'
   48 | class QT6_ONLY(Q_CORE_EXPORT) QChar {
      |                               ^~~~~
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:48:31: note:   no known conversion for argument 1 from 'IconId' to 'const QChar&'
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:48:31: note: candidate: 'constexpr QChar::QChar(QChar&&)'
/nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qchar.h:48:31: note:   no known conversion for argument 1 from 'IconId' to 'QChar&&'
ninja: build stopped: subcommand failed.
```
### Additional context

Recent Qt updates are the likely culprit

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0-dev-pre20250410-81d4769
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ersei/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ersei/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ersei/etc/xdg/nix/nix.conf:/home/ersei/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ersei/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ersei/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/fx0jqydy4scvvsmikv6q1rm0zskqs807-lix-2.93.0-dev-pre20250410-81d4769/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`

### Notify maintainers

@Artturin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/399790
