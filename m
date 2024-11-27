From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libsForQt5.discover
Date: Wed, 27 Nov 2024 14:39:23 +0000
Message-ID: <359592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359592
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `libsForQt5.discover`

## Build log

Build Log
```
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/2k2h3ccnshq4xn7lq1rhr48gnb75q7ki-discover-5.27.11.tar.xz
source root is discover-5.27.11
setting SOURCE_DATE_EPOCH to timestamp 1709726363 of file discover-5.27.11/update/main.cpp
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/doc/discover -DCMAKE_INSTALL_INFODIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/include -DCMAKE_INSTALL_SBINDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0/bin/ranlib -DCMAKE_AR=/nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11 -DKDE_INSTALL_EXECROOTDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11 -DKDE_INSTALL_BINDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/bin -DKDE_INSTALL_SBINDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/sbin -DKDE_INSTALL_LIBDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/lib/cmake -DKDE_INSTALL_INCLUDEDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_DATAROOTDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share -DKDE_INSTALL_DATADIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/kconf_update -DKDE_INSTALL_KSERVICES5DIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/kservices5 -DKDE_INSTALL_KSERVICETYPES5DIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/kservicetypes5 -DKDE_INSTALL_KXMLGUI5DIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/kxmlgui5 -DKDE_INSTALL_KNOTIFY5RCDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/knotifications5 -DKDE_INSTALL_ICONDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/appdata -DKDE_INSTALL_MANDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/man -DKDE_INSTALL_INFODIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/etc -DKDE_INSTALL_CONFDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/etc/xdg/autostart -DKDE_INSTALL_QTPLUGINDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/lib/qt-5.15.15/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/lib/qt-5.15.15/plugins -DKDE_INSTALL_QMLDIR=/nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11/lib/qt-5.15.15/qml
[33mCMake Warning (dev) at CMakeLists.txt:1 (project):
  cmake_minimum_required() should be called prior to this top-level project()
  call.  Please see the cmake-commands(7) manual for usage documentation of
  both commands.
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
-- The C compiler identification is GNU 13.3.0
-- The CXX compiler identification is GNU 13.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
[0mInstalling in /nix/store/wvk8ff50f46hybrh9mwd5937g1l1v311-discover-5.27.11. Run /build/discover-5.27.11/build/prefix.sh to set the environment for discover.[0m
-- Looking for __GLIBC__
-- Looking for __GLIBC__ - found
-- Performing Test _OFFT_IS_64BIT
-- Performing Test _OFFT_IS_64BIT - Success
-- Performing Test HAVE_DATE_TIME
-- Performing Test HAVE_DATE_TIME - Success
-- Found PkgConfig: /nix/store/f1gamyykr0f8n4afy910ass2jx2g9zkv-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Found KF5CoreAddons: /nix/store/i6yn14hw206k6wwh6fx3ai5352877gby-kcoreaddons-5.116.0-dev/lib/cmake/KF5CoreAddons/KF5CoreAddonsConfig.cmake (found version "5.116.0")
-- Found KF5Config: /nix/store/whdwjnmwc05gdkg9s7gg28ra3qdzv6lw-kconfig-5.116.0-dev/lib/cmake/KF5Config/KF5ConfigConfig.cmake (found version "5.116.0")
-- Found KF5Crash: /nix/store/9g7xmzpqac1b9wrs7v4xh39chwm5qc16-kcrash-5.116.0-dev/lib/cmake/KF5Crash/KF5CrashConfig.cmake (found version "5.116.0")
-- Found KF5DBusAddons: /nix/store/a8v0gx1jrjz9m2jpm981l6l35wiv6rl7-kdbusaddons-5.116.0-dev/lib/cmake/KF5DBusAddons/KF5DBusAddonsConfig.cmake (found version "5.116.0")
-- Found Gettext: /nix/store/6xqkmada5jpx49dbrl9zjgzslcxzzr17-gettext-0.21.1/bin/msgmerge (found version "0.21.1")
-- Found KF5I18n: /nix/store/n751hjn01cmqbnkpd17a2aid9mml1vqh-ki18n-5.116.0-dev/lib/cmake/KF5I18n/KF5I18nConfig.cmake (found version "5.116.0")
-- Found KF5Archive: /nix/store/jn24kk58gxygyg73rlr48bxg542b3b5d-karchive-5.116.0-dev/lib/cmake/KF5Archive/KF5ArchiveConfig.cmake (found version "5.116.0")
-- Found KF5XmlGui: /nix/store/1j2w21cv9lj4cvl919ckys7wg1js0gw8-kxmlgui-5.116.0-dev/lib/cmake/KF5XmlGui/KF5XmlGuiConfig.cmake (found version "5.116.0")
-- Found X11: /nix/store/qypxaa1d0a9vyxgcsqv2nkcdd0f8w4al-xorgproto-2024.1/include
-- Looking for XOpenDisplay in /nix/store/qrj5f1mb08k5jg7y9ikzb1njli0gvmxz-libX11-1.8.10/lib/libX11.so;/nix/store/hpd1dss7lmrywlr37vncyzbhzp6rgri5-libXext-1.3.6/lib/libXext.so
-- Looking for XOpenDisplay in /nix/store/qrj5f1mb08k5jg7y9ikzb1njli0gvmxz-libX11-1.8.10/lib/libX11.so;/nix/store/hpd1dss7lmrywlr37vncyzbhzp6rgri5-libXext-1.3.6/lib/libXext.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Found KF5KIO: /nix/store/5657j9jh22zrbv9hnvwhjc3167p0ba2a-kio-5.116.0-dev/lib/cmake/KF5KIO/KF5KIOConfig.cmake (found version "5.116.0")
-- Found KF5Declarative: /nix/store/g42nywzs70gsv8x7afc1c62p3w7fs1ym-kdeclarative-5.116.0-dev/lib/cmake/KF5Declarative/KF5DeclarativeConfig.cmake (found version "5.116.0")
-- Found KF5KCMUtils: /nix/store/ip2hccdd5zs5n43759z0j1zxii7wvklq-kcmutils-5.116.0-dev/lib/cmake/KF5KCMUtils/KF5KCMUtilsConfig.cmake (found version "5.116.0")
-- Found KF5IdleTime: /nix/store/2a7dhls2s16y3838ni5xrm10qdfd4217-kidletime-5.116.0-dev/lib/cmake/KF5IdleTime/KF5IdleTimeConfig.cmake (found version "5.116.0")
-- Found KF5Notifications: /nix/store/bszjgah1m99cnprgild4kn98b1jq1cx0-knotifications-5.116.0-dev/lib/cmake/KF5Notifications/KF5NotificationsConfig.cmake (found version "5.116.0")
-- Found KF5Purpose: /nix/store/15lzas4swsm3j8krl14zd4l16h0qd2sj-purpose-5.116.0-dev/lib/cmake/KF5Purpose/KF5PurposeConfig.cmake (found version "5.116.0")
-- Found KF5: success (found suitable version "5.116.0", minimum required is "5.102.0") found components: CoreAddons Config Crash DBusAddons I18n Archive XmlGui KIO Declarative KCMUtils IdleTime Notifications Purpose
-- Could NOT find packagekitqt5 (missing: packagekitqt5_DIR)
-- Checking for module 'flatpak>=0.11.8'
--   Found flatpak, version 1.14.10
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Checking for module 'fwupd>=1.5.0'
--   Found fwupd, version 2.0.1
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Checking for module 'libmarkdown'
--   Found libmarkdown, version 3.0.0d
-- Checking for module 'ostree-1'
--   Found ostree-1, version 2024.8
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Checking for module 'rpm-ostree-1'
--   No package 'rpm-ostree-1' found
[33mCMake Warning at libdiscover/backends/CMakeLists.txt:31 (find_package):
  By not providing "FindSnapd.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "Snapd", but
  CMake did not find one.

  Could not find a package configuration file provided by "Snapd" with any of
  the following names:

    SnapdConfig.cmake
    snapd-config.cmake

  Add the installation prefix of "Snapd" to CMAKE_PREFIX_PATH or set
  "Snapd_DIR" to a directory containing one of the above files.  If "Snapd"
  provides a separate development package or SDK, be sure it has been
  installed.

[0m
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
-- The following features have been enabled:

 * Flatpak, Library that exposes flatpak repositories. Required to build the Flatpak backend
 * Fwupd, Exposes fwupd
 * Ostree, Library to manage ostree repository. Required to build the rpm-ostree backend

-- The following RUNTIME packages have been found:

 * KF5Kirigami2 (required version >= 2.7.0), KDE's lightweight user interface framework for mobile and convergent applications, <https://techbase.kde.org/Kirigami>
   Required by discover qml components

-- The following OPTIONAL packages have been found:

 * Qt5WebView
 * AppStreamQt5 (required version >= 1.0), Library that lists Appstream resources, <https://www.freedesktop.org>
   Required to build the PackageKit, Flatpak and Snap backends
 * KF5Attica (required version >= 5.116.0), KDE Framework that implements the Open Collaboration Services API
   Required to build the KNewStuff3 backend
 * KF5NewStuff (required version >= 5.53), Qt library that allows to interact with KNewStuff implementations
   Required to build the KNS backend
 * KUserFeedback

-- The following REQUIRED packages have been found:

 * ECM (required version >= 5.102.0)
 * Qt5Test
 * Qt5Qml (required version >= 5.15.15)
 * Qt5QmlModels (required version >= 5.15.15)
 * PkgConfig
 * Qt5DBus (required version >= 5.15.2)
 * KF5Crash (required version >= 5.102.0)
 * KF5DBusAddons (required version >= 5.102.0)
 * Gettext
 * KF5I18n (required version >= 5.102.0)
 * KF5Archive (required version >= 5.102.0)
 * KF5Config (required version >= 5.116.0)
 * KF5CoreAddons (required version >= 5.116.0)
 * KF5XmlGui (required version >= 5.116.0)
 * Qt5Gui (required version >= 5.15.2)
 * Qt5Concurrent (required version >= 5.15.2)
 * KF5KIO (required version >= 5.102.0)
 * Qt5Quick (required version >= 5.15.2)
 * KF5Declarative (required version >= 5.102.0)
 * KF5KCMUtils (required version >= 5.102.0)
 * KF5IdleTime (required version >= 5.102.0)
 * KF5Notifications (required version >= 5.102.0)
 * KF5Purpose (required version >= 5.102.0)
 * KF5 (required version >= 5.102.0)
 * Qt5Core
 * Qt5Network
 * Qt5Widgets
 * Qt5 (required version >= 5.15)

-- The following features have been disabled:

 * RpmOstree, rpm-ostree binary to manage the system. Required to build the rpm-ostree backend

-- The following OPTIONAL packages have not been found:

 * packagekitqt5 (required version >= 1.0.1), Library that exposes PackageKit resources, <https://www.freedesktop.org/software/PackageKit/>
   Required to build the PackageKit backend
 * Snapd, Library that exposes Snapd, <https://www.snapcraft.io>
   Required to build the Snap backend

-- Configuring done (5.6s)
-- Generating done (0.1s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_OLDINCLUDEDIR
    CMAKE_POLICY_DEFAULT_CMP0025

[0m
-- Build files have been written to: /build/discover-5.27.11/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12 SHELL=/nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37/bin/bash
[  2%] Built target DiscoverCommon_autogen_timestamp_deps
[  2%] [34m[1mGenerating ts...[0m
[  2%] Built target DiscoverNotifiers_autogen_timestamp_deps
[  2%] [34m[1mGenerating mo...[0m
[  2%] Built target kcm_updates-kcm-desktop-gen
[  3%] [34m[1mAutomatic MOC for target DiscoverCommon[0m
[  4%] [34m[1mAutomatic MOC for target DiscoverNotifiers[0m
[  4%] Built target tsfiles-6a0b050736894c73f467ede3e64c0f2b
[  4%] Built target kcm_updates_autogen_timestamp_deps
[  5%] [34m[1mAutomatic MOC for target kcm_updates[0m
[  5%] Built target DiscoverNotifiers_autogen
[  6%] [32mBuilding CXX object libdiscover/notifiers/CMakeFiles/DiscoverNotifiers.dir/BackendNotifierModule.cpp.o[0m
[  7%] [32mBuilding CXX object libdiscover/notifiers/CMakeFiles/DiscoverNotifiers.dir/DiscoverNotifiers_autogen/mocs_compilation.cpp.o[0m
[  7%] Built target kcm_updates_autogen
[  8%] [34m[1mGenerating updatessettings.h, updatessettings.cpp[0m
[  8%] [34m[1mGenerating discoversettings.h, discoversettings.cpp[0m
[  9%] [34m[1mGenerating discoversettings.moc[0m
[  9%] [34m[1mGenerating updatessettings.moc[0m
[ 10%] [32mBuilding CXX object kcm/CMakeFiles/kcm_updates.dir/discoverdata.cpp.o[0m
[ 11%] [32mBuilding CXX object kcm/CMakeFiles/kcm_updates.dir/kcm_updates_autogen/mocs_compilation.cpp.o[0m
[ 11%] [32mBuilding CXX object kcm/CMakeFiles/kcm_updates.dir/updates.cpp.o[0m
[ 12%] [32mBuilding CXX object kcm/CMakeFiles/kcm_updates.dir/updatessettings.cpp.o[0m
[ 12%] [32mBuilding CXX object kcm/CMakeFiles/kcm_updates.dir/updatesdata.cpp.o[0m
[ 12%] Built target pofiles-6a0b050736894c73f467ede3e64c0f2b
[ 13%] [32mBuilding CXX object kcm/CMakeFiles/kcm_updates.dir/discoversettings.cpp.o[0m
[ 13%] Built target DiscoverCommon_autogen
[ 14%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/DiscoverCommon_autogen/mocs_compilation.cpp.o[0m
[ 17%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/Category/CategoriesReader.cpp.o[0m
[ 17%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/Category/CategoryModel.cpp.o[0m
[ 17%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/Category/Category.cpp.o[0m
[ 18%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/ReviewsBackend/AbstractReviewsBackend.cpp.o[0m
[ 18%] [32m[1mLinking CXX shared library ../../bin/libDiscoverNotifiers.so[0m
[ 18%] Built target DiscoverNotifiers
[ 18%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/ReviewsBackend/Rating.cpp.o[0m
[ 18%] Built target FlatpakNotifier_autogen_timestamp_deps
[ 19%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/ReviewsBackend/Review.cpp.o[0m
[ 19%] Built target DiscoverNotifier_autogen_timestamp_deps
[ 20%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/ReviewsBackend/ReviewsModel.cpp.o[0m
[ 20%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/Transaction/AddonList.cpp.o[0m
[ 21%] [34m[1mAutomatic MOC for target FlatpakNotifier[0m
[ 21%] Built target FlatpakNotifier_autogen
[ 22%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/Transaction/Transaction.cpp.o[0m
[01m[K/build/discover-5.27.11/kcm/updates.cpp:[m[K In constructor '[01m[KUpdates::[01;32m[KUpdates[m[K(QObject*, const QVariantList&)[m[K':
[01m[K/build/discover-5.27.11/kcm/updates.cpp:23:44:[m[K [01;35m[Kwarning: [m[K'[01m[KKQuickAddons::ManagedConfigModule::[01;32m[KManagedConfigModule[m[K(QObject*, const QVariantList&)[m[K' is deprecated: Since 5.104. Use ManagedConfigModule(QObject*, KPluginMetaData, QVariantList) [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   23 |     , m_discoverData(new DiscoverData(this)[01;35m[K)[m[K
      |                                            [01;35m[K^[m[K
In file included from [01m[K/nix/store/g42nywzs70gsv8x7afc1c62p3w7fs1ym-kdeclarative-5.116.0-dev/include/KF5/KDeclarative/KQuickAddons/ManagedConfigModule:1[m[K,
                 from [01m[K/build/discover-5.27.11/kcm/updates.h:9[m[K,
                 from [01m[K/build/discover-5.27.11/kcm/updates.cpp:7[m[K:
[01m[K/nix/store/g42nywzs70gsv8x7afc1c62p3w7fs1ym-kdeclarative-5.116.0-dev/include/KF5/KDeclarative/kquickaddons/managedconfigmodule.h:142:14:[m[K [01;36m[Knote: [m[Kdeclared here
  142 |     explicit [01;36m[KManagedConfigModule[m[K(QObject *parent = nullptr, const QVariantList &args = QVariantList());
      |              [01;36m[K^~~~~~~~~~~~~~~~~~~[m[K
[01m[K/build/discover-5.27.11/kcm/updates.cpp:30:17:[m[K [01;35m[Kwarning: [m[K'[01m[Kvoid KQuickAddons::ConfigModule::[01;32m[KsetAboutData[m[K(const KAboutData*)[m[K' is deprecated: Since 5.104. See API docs. [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   30 |     [01;35m[KsetAboutData(new KAboutData(QStringLiteral("kcm_updates"),[m[K
      |     [01;35m[K~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
   31 | [01;35m[K                                i18n("Software Update"),[m[K
      |                                 [01;35m[K~~~~~~~~~~~~~~~~~~~~~~~~[m[K
   32 | [01;35m[K                                QStringLiteral("1.0"),[m[K
      |                                 [01;35m[K~~~~~~~~~~~~~~~~~~~~~~[m[K
   33 | [01;35m[K                                i18n("Configure software update settings"),[m[K
      |                                 [01;35m[K~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
   34 | [01;35m[K                                KAboutLicense::LGPL))[m[K;
      |                                 [01;35m[K~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K/nix/store/g42nywzs70gsv8x7afc1c62p3w7fs1ym-kdeclarative-5.116.0-dev/include/KF5/KDeclarative/KQuickAddons/ConfigModule:1[m[K,
                 from [01m[K/nix/store/g42nywzs70gsv8x7afc1c62p3w7fs1ym-kdeclarative-5.116.0-dev/include/KF5/KDeclarative/kquickaddons/managedconfigmodule.h:11[m[K:
[01m[K/nix/store/g42nywzs70gsv8x7afc1c62p3w7fs1ym-kdeclarative-5.116.0-dev/include/KF5/KDeclarative/kquickaddons/configmodule.h:223:10:[m[K [01;36m[Knote: [m[Kdeclared here
  223 |     void [01;36m[KsetAboutData[m[K(const KAboutData *about);
      |          [01;36m[K^~~~~~~~~~~~[m[K
[01m[K/build/discover-5.27.11/libdiscover/Category/Category.cpp:[m[K In function '[01m[KQDebug[01;32m[K operator<<[m[K(QDebug, const CategoryFilter&)[m[K':
[01m[K/build/discover-5.27.11/libdiscover/Category/Category.cpp:249:14:[m[K [01;35m[Kwarning: [m[Kunused variable '[01m[Kx[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-variable-Wunused-variable]8;;[m[K]
  249 |     if (auto [01;35m[Kx[m[K = std::get_if<QString>(&filter.value)) {
      |              [01;35m[K^[m[K
[ 23%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/Transaction/TransactionListener.cpp.o[0m
[ 23%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/Transaction/TransactionModel.cpp.o[0m
[ 24%] [34m[1mAutomatic MOC for target DiscoverNotifier[0m
[ 24%] [32m[1mLinking CXX shared module ../bin/kcm_updates.so[0m
[ 25%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/UpdateModel/UpdateItem.cpp.o[0m
[ 25%] Built target DiscoverNotifier_autogen
[ 25%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/UpdateModel/UpdateModel.cpp.o[0m
[ 26%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/resources/DiscoverAction.cpp.o[0m
[ 27%] Built target kcm_updates
[ 28%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/resources/ResourcesModel.cpp.o[0m
[ 28%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/resources/ResourcesProxyModel.cpp.o[0m
[ 29%] [32mBuilding CXX object libdiscover/backends/FlatpakBackend/CMakeFiles/FlatpakNotifier.dir/FlatpakNotifier_autogen/mocs_compilation.cpp.o[0m
[ 30%] [32mBuilding CXX object libdiscover/backends/FlatpakBackend/CMakeFiles/FlatpakNotifier.dir/FlatpakNotifier.cpp.o[0m
[ 31%] [34m[1mGenerating updatessettings.h, updatessettings.cpp[0m
[ 31%] [34m[1mGenerating updatessettings.moc[0m
[ 31%] [32mBuilding CXX object notifier/CMakeFiles/DiscoverNotifier.dir/DiscoverNotifier_autogen/mocs_compilation.cpp.o[0m
[ 32%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/resources/PackageState.cpp.o[0m
[ 34%] [32mBuilding CXX object notifier/CMakeFiles/DiscoverNotifier.dir/BackendNotifierFactory.cpp.o[0m
[ 35%] [32mBuilding CXX object notifier/CMakeFiles/DiscoverNotifier.dir/DiscoverNotifier.cpp.o[0m
[ 35%] [32mBuilding CXX object notifier/CMakeFiles/DiscoverNotifier.dir/NotifierItem.cpp.o[0m
[ 36%] [32mBuilding CXX object notifier/CMakeFiles/DiscoverNotifier.dir/UnattendedUpdates.cpp.o[0m
[ 37%] [32mBuilding CXX object notifier/CMakeFiles/DiscoverNotifier.dir/main.cpp.o[0m
[01m[K/build/discover-5.27.11/libdiscover/resources/ResourcesProxyModel.cpp:[m[K In member function '[01m[Kbool ResourcesProxyModel::[01;32m[KlessThan[m[K(AbstractResource*, AbstractResource*) const[m[K':
[01m[K/build/discover-5.27.11/libdiscover/resources/ResourcesProxyModel.cpp:392:27:[m[K [01;35m[Kwarning: [m[K'[01m[Kbool QVariant::[01;32m[Koperator<[m[K(const QVariant&) const[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  392 |         ret = leftValue < [01;35m[KrightValue[m[K;
      |                           [01;35m[K^~~~~~~~~~[m[K
In file included from [01m[K/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/include/QtCore/qabstractitemmodel.h:43[m[K,
                 from [01m[K/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/include/QtCore/qabstractproxymodel.h:43[m[K,
                 from [01m[K/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/include/QtCore/qsortfilterproxymodel.h:43[m[K,
                 from [01m[K/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/include/QtCore/QSortFilterProxyModel:1[m[K,
                 from [01m[K/build/discover-5.27.11/libdiscover/resources/ResourcesProxyModel.h:11[m[K,
                 from [01m[K/build/discover-5.27.11/libdiscover/resources/ResourcesProxyModel.cpp:8[m[K:
[01m[K/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/include/QtCore/qvariant.h:467:31:[m[K [01;36m[Knote: [m[Kdeclared here
  467 |     QT_DEPRECATED inline bool [01;36m[Koperator[m[K<(const QVariant &v) const
      |                               [01;36m[K^~~~~~~~[m[K
[ 37%] [32mBuilding CXX object notifier/CMakeFiles/DiscoverNotifier.dir/updatessettings.cpp.o[0m
[ 37%] [32m[1mLinking CXX shared module ../../../bin/FlatpakNotifier.so[0m
[ 38%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/resources/ResourcesUpdatesModel.cpp.o[0m
[ 38%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/resources/StandardBackendUpdater.cpp.o[0m
[ 38%] Built target FlatpakNotifier
[ 39%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/resources/SourcesModel.cpp.o[0m
[ 40%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/resources/AbstractResourcesBackend.cpp.o[0m
[ 40%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/resources/AbstractResource.cpp.o[0m
[ 41%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/resources/AbstractBackendUpdater.cpp.o[0m
[01m[K/build/discover-5.27.11/notifier/DiscoverNotifier.cpp:186:70:[m[K [01;35m[Kwarning: [m[K'[01m[KQNetworkConfiguration[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  186 | static bool isConnectionAdequate(const QNetworkConfiguration &network[01;35m[K)[m[K
      |                                                                      [01;35m[K^[m[K
In file included from [01m[K/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/include/QtNetwork/qnetworkconfigmanager.h:49[m[K,
                 from [01m[K/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/include/QtNetwork/QNetworkConfigurationManager:1[m[K,
                 from [01m[K/build/discover-5.27.11/notifier/DiscoverNotifier.cpp:18[m[K:
[01m[K/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/include/QtNetwork/qnetworkconfiguration.h:62:56:[m[K [01;36m[Knote: [m[Kdeclared here
   62 | class QT_DEPRECATED_BEARER_MANAGEMENT Q_NETWORK_EXPORT [01;36m[KQNetworkConfiguration[m[K
      |                                                        [01;36m[K^~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/build/discover-5.27.11/notifier/DiscoverNotifier.cpp:[m[K In function '[01m[Kbool[01;32m[K isConnectionAdequate[m[K(const QNetworkConfiguration&)[m[K':
[01m[K/build/discover-5.27.11/notifier/DiscoverNotifier.cpp:188:60:[m[K [01;35m[Kwarning: [m[K'[01m[KQNetworkConfiguration[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  188 |     return (network.bearerType() == QNetworkConfiguration::[01;35m[KBearerEthernet[m[K || network.bearerType() == QNetworkConfiguration::BearerWLAN);
      |                                                            [01;35m[K^~~~~~~~~~~~~~[m[K
[01m[K/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/include/QtNetwork/qnetworkconfiguration.h:62:56:[m[K [01;36m[Knote: [m[Kdeclared here
   62 | class QT_DEPRECATED_BEARER_MANAGEMENT Q_NETWORK_EXPORT [01;36m[KQNetworkConfiguration[m[K
      |                                                        [01;36m[K^~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/build/discover-5.27.11/notifier/DiscoverNotifier.cpp:188:125:[m[K [01;35m[Kwarning: [m[K'[01m[KQNetworkConfiguration[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  188 |     return (network.bearerType() == QNetworkConfiguration::BearerEthernet || network.bearerType() == QNetworkConfiguration::[01;35m[KBearerWLAN[m[K);
      |                                                                                                                             [01;35m[K^~~~~~~~~~[m[K
[01m[K/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/include/QtNetwork/qnetworkconfiguration.h:62:56:[m[K [01;36m[Knote: [m[Kdeclared here
   62 | class QT_DEPRECATED_BEARER_MANAGEMENT Q_NETWORK_EXPORT [01;36m[KQNetworkConfiguration[m[K
      |                                                        [01;36m[K^~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/build/discover-5.27.11/notifier/DiscoverNotifier.cpp:[m[K In member function '[01m[Kvoid DiscoverNotifier::[01;32m[KrecheckSystemUpdateNeeded[m[K()[m[K':
[01m[K/build/discover-5.27.11/notifier/DiscoverNotifier.cpp:290:25:[m[K [01;35m[Kwarning: [m[K'[01m[KQNetworkConfigurationManager[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  290 |         m_manager = new [01;35m[KQNetworkConfigurationManager[m[K(this);
      |                         [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/include/QtNetwork/qnetworkconfigmanager.h:59:56:[m[K [01;36m[Knote: [m[Kdeclared here
   59 | class QT_DEPRECATED_BEARER_MANAGEMENT Q_NETWORK_EXPORT [01;36m[KQNetworkConfigurationManager[m[K : public QObject
      |                                                        [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/build/discover-5.27.11/notifier/DiscoverNotifier.cpp:291:59:[m[K [01;35m[Kwarning: [m[K'[01m[KQNetworkConfigurationManager[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  291 |         connect(m_manager, &QNetworkConfigurationManager::[01;35m[KonlineStateChanged[m[K, this, &DiscoverNotifier::stateChanged);
      |                                                           [01;35m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/include/QtNetwork/qnetworkconfigmanager.h:59:56:[m[K [01;36m[Knote: [m[Kdeclared here
   59 | class QT_DEPRECATED_BEARER_MANAGEMENT Q_NETWORK_EXPORT [01;36m[KQNetworkConfigurationManager[m[K : public QObject
      |                                                        [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[ 42%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/resources/AbstractSourcesBackend.cpp.o[0m
[ 42%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/resources/StoredResultsStream.cpp.o[0m
[ 43%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/DiscoverBackendsFactory.cpp.o[0m
[ 44%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/ScreenshotsModel.cpp.o[0m
[ 44%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/ApplicationAddonsModel.cpp.o[0m
[ 45%] [32m[1mLinking CXX executable ../bin/DiscoverNotifier[0m
[ 46%] Built target DiscoverNotifier
[ 47%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/CachedNetworkAccessManager.cpp.o[0m
[ 48%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/libdiscover_debug.cpp.o[0m
[ 48%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/appstream/OdrsReviewsBackend.cpp.o[0m
[ 50%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/appstream/AppStreamIntegration.cpp.o[0m
[ 50%] [32mBuilding CXX object libdiscover/CMakeFiles/DiscoverCommon.dir/appstream/AppStreamUtils.cpp.o[0m
[01m[K/build/discover-5.27.11/libdiscover/appstream/OdrsReviewsBackend.cpp:[m[K In constructor '[01m[KOdrsReviewsBackend::[01;32m[KOdrsReviewsBackend[m[K()[m[K':
[01m[K/build/discover-5.27.11/libdiscover/appstream/OdrsReviewsBackend.cpp:46:35:[m[K [01;35m[Kwarning: [m[K'[01m[KQNetworkConfigurationManager[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   46 |     QNetworkConfigurationManager *[01;35m[Kmanager[m[K = new QNetworkConfigurationManager(this);
      |                                   [01;35m[K^~~~~~~[m[K
In file included from [01m[K/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/include/QtNetwork/QNetworkConfigurationManager:1[m[K,
                 from [01m[K/build/discover-5.27.11/libdiscover/appstream/OdrsReviewsBackend.cpp:35[m[K:
[01m[K/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/include/QtNetwork/qnetworkconfigmanager.h:59:56:[m[K [01;36m[Knote: [m[Kdeclared here
   59 | class QT_DEPRECATED_BEARER_MANAGEMENT Q_NETWORK_EXPORT [01;36m[KQNetworkConfigurationManager[m[K : public QObject
      |                                                        [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/build/discover-5.27.11/libdiscover/appstream/OdrsReviewsBackend.cpp:46:49:[m[K [01;35m[Kwarning: [m[K'[01m[KQNetworkConfigurationManager[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   46 |     QNetworkConfigurationManager *manager = new [01;35m[KQNetworkConfigurationManager[m[K(this);
      |                                                 [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/include/QtNetwork/qnetworkconfigmanager.h:59:56:[m[K [01;36m[Knote: [m[Kdeclared here
   59 | class QT_DEPRECATED_BEARER_MANAGEMENT Q_NETWORK_EXPORT [01;36m[KQNetworkConfigurationManager[m[K : public QObject
      |                                                        [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K/build/discover-5.27.11/libdiscover/appstream/OdrsReviewsBackend.cpp:48:53:[m[K [01;35m[Kwarning: [m[K'[01m[KQNetworkConfigurationManager[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   48 |     connect(manager, &QNetworkConfigurationManager::[01;35m[KonlineStateChanged[m[K, this, [this](bool online) {
      |                                                     [01;35m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/yzwd3xa66zrq4iihfj5vpxr3xzlsrphk-qtbase-5.15.15-dev/include/QtNetwork/qnetworkconfigmanager.h:59:56:[m[K [01;36m[Knote: [m[Kdeclared here
   59 | class QT_DEPRECATED_BEARER_MANAGEMENT Q_NETWORK_EXPORT [01;36m[KQNetworkConfigurationManager[m[K : public QObject
      |                                                        [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[ 51%] [32m[1mLinking CXX shared library ../bin/libDiscoverCommon.so[0m
[ 51%] Built target DiscoverCommon
[ 51%] Built target kns-backend_autogen_timestamp_deps
[ 51%] Built target fwupd-backend_autogen_timestamp_deps
[ 51%] Built target knsbackendtest_autogen_timestamp_deps
[ 51%] Built target flatpak-backend_autogen_timestamp_deps
[ 51%] Built target plasma-discover-exporter_autogen_timestamp_deps
[ 51%] Built target plasma-discover-update_autogen_timestamp_deps
[ 51%] Built target plasma-discover_autogen_timestamp_deps
[ 52%] [34m[1mAutomatic MOC for target flatpak-backend[0m
[ 52%] [34m[1mAutomatic MOC for target knsbackendtest[0m
[ 53%] [34m[1mAutomatic MOC for target fwupd-backend[0m
[ 53%] [34m[1mAutomatic MOC for target plasma-discover-exporter[0m
[ 53%] [34m[1mAutomatic MOC for target kns-backend[0m
[ 53%] [34m[1mAutomatic MOC for target plasma-discover[0m
[ 54%] [34m[1mAutomatic MOC for target plasma-discover-update[0m
[ 54%] Built target plasma-discover-update_autogen
[ 55%] [32mBuilding CXX object update/CMakeFiles/plasma-discover-update.dir/plasma-discover-update_autogen/mocs_compilation.cpp.o[0m
[ 56%] [32mBuilding CXX object update/CMakeFiles/plasma-discover-update.dir/main.cpp.o[0m
[ 56%] [32mBuilding CXX object update/CMakeFiles/plasma-discover-update.dir/DiscoverUpdate.cpp.o[0m
[ 56%] Built target plasma-discover-exporter_autogen
[ 57%] [32mBuilding CXX object exporter/CMakeFiles/plasma-discover-exporter.dir/plasma-discover-exporter_autogen/mocs_compilation.cpp.o[0m
[ 58%] [32mBuilding CXX object exporter/CMakeFiles/plasma-discover-exporter.dir/main.cpp.o[0m
[ 58%] [32mBuilding CXX object exporter/CMakeFiles/plasma-discover-exporter.dir/DiscoverExporter.cpp.o[0m
[ 58%] Built target knsbackendtest_autogen
[ 59%] [32mBuilding CXX object libdiscover/backends/KNSBackend/tests/CMakeFiles/knsbackendtest.dir/knsbackendtest_autogen/mocs_compilation.cpp.o[0m
[ 59%] [32mBuilding CXX object libdiscover/backends/KNSBackend/tests/CMakeFiles/knsbackendtest.dir/KNSBackendTest.cpp.o[0m
[ 59%] Built target kns-backend_autogen
[ 59%] [32mBuilding CXX object libdiscover/backends/KNSBackend/CMakeFiles/kns-backend.dir/kns-backend_autogen/mocs_compilation.cpp.o[0m
[ 60%] [32mBuilding CXX object libdiscover/backends/KNSBackend/CMakeFiles/kns-backend.dir/KNSBackend.cpp.o[0m
[ 61%] [32mBuilding CXX object libdiscover/backends/KNSBackend/CMakeFiles/kns-backend.dir/KNSResource.cpp.o[0m
[ 61%] Built target fwupd-backend_autogen
[ 62%] [32mBuilding CXX object libdiscover/backends/FwupdBackend/CMakeFiles/fwupd-backend.dir/fwupd-backend_autogen/mocs_compilation.cpp.o[0m
[ 62%] Built target flatpak-backend_autogen
[ 62%] [32mBuilding CXX object libdiscover/backends/KNSBackend/CMakeFiles/kns-backend.dir/KNSReviews.cpp.o[0m
[ 62%] Built target plasma-discover_autogen
[ 62%] [32mBuilding CXX object libdiscover/backends/FwupdBackend/CMakeFiles/fwupd-backend.dir/FwupdResource.cpp.o[0m
[ 62%] [34m[1mAutomatic RCC for resources.qrc[0m
[ 63%] [32mBuilding CXX object libdiscover/backends/FlatpakBackend/CMakeFiles/flatpak-backend.dir/flatpak-backend_autogen/mocs_compilation.cpp.o[0m
[ 64%] [32mBuilding CXX object libdiscover/backends/FlatpakBackend/CMakeFiles/flatpak-backend.dir/FlatpakResource.cpp.o[0m
[ 65%] [32mBuilding CXX object libdiscover/backends/FwupdBackend/CMakeFiles/fwupd-backend.dir/FwupdBackend.cpp.o[0m
[ 67%] [32m[1mLinking CXX executable ../bin/plasma-discover-exporter[0m
In file included from [01m[K/build/discover-5.27.11/build/libdiscover/backends/KNSBackend/kns-backend_autogen/EWIEGA46WW/../../../../../../libdiscover/backends/KNSBackend/KNSReviews.h:11[m[K,
                 from [01m[K/build/discover-5.27.11/build/libdiscover/backends/KNSBackend/kns-backend_autogen/EWIEGA46WW/moc_KNSReviews.cpp:10[m[K,
                 from [01m[K/build/discover-5.27.11/build/libdiscover/backends/KNSBackend/kns-backend_autogen/mocs_compilation.cpp:4[m[K:
[01m[K/nix/store/rja2akq3iv6w1v0b1aj2ccz73mgipzx3-knewstuff-5.116.0-dev/include/KF5/KNewStuff3/knewstuffcore_version.h:11:112:[m[K [01;36m[Knote: [m[K'[01m[K#pragma message: Deprecated header. Since 5.29, use #include <knewstuff_version.h> & KNEWSTUFF_VERSION instead[m[K'
   11 | #pragma message("Deprecated header. Since 5.29, use #include <knewstuff_version.h> & KNEWSTUFF_VERSION instead"[01;36m[K)[m[K
      |                                                                                                                [01;36m[K^[m[K
[ 68%] [32m[1mLinking CXX executable ../bin/plasma-discover-update[0m
In file included from [01m[K/build/discover-5.27.11/libdiscover/backends/KNSBackend/KNSBackend.cpp:25[m[K:
[01m[K/nix/store/rja2akq3iv6w1v0b1aj2ccz73mgipzx3-knewstuff-5.116.0-dev/include/KF5/KNewStuff3/knewstuffcore_version.h:11:112:[m[K [01;36m[Knote: [m[K'[01m[K#pragma message: Deprecated header. Since 5.29, use #include <knewstuff_version.h> & KNEWSTUFF_VERSION instead[m[K'
   11 | #pragma message("Deprecated header. Since 5.29, use #include <knewstuff_version.h> & KNEWSTUFF_VERSION instead"[01;36m[K)[m[K
      |                                                                                                                [01;36m[K^[m[K
In file included from [01m[K/build/discover-5.27.11/libdiscover/backends/KNSBackend/KNSReviews.h:11[m[K,
                 from [01m[K/build/discover-5.27.11/libdiscover/backends/KNSBackend/KNSReviews.cpp:7[m[K:
[01m[K/nix/store/rja2akq3iv6w1v0b1aj2ccz73mgipzx3-knewstuff-5.116.0-dev/include/KF5/KNewStuff3/knewstuffcore_version.h:11:112:[m[K [01;36m[Knote: [m[K'[01m[K#pragma message: Deprecated header. Since 5.29, use #include <knewstuff_version.h> & KNEWSTUFF_VERSION instead[m[K'
   11 | #pragma message("Deprecated header. Since 5.29, use #include <knewstuff_version.h> & KNEWSTUFF_VERSION instead"[01;36m[K)[m[K
      |                                                                                                                [01;36m[K^[m[K
[ 68%] Built target plasma-discover-exporter
In file included from [01m[K/build/discover-5.27.11/libdiscover/backends/KNSBackend/KNSReviews.h:11[m[K,
                 from [01m[K/build/discover-5.27.11/libdiscover/backends/KNSBackend/KNSBackend.cpp:35[m[K:
[01m[K/nix/store/rja2akq3iv6w1v0b1aj2ccz73mgipzx3-knewstuff-5.116.0-dev/include/KF5/KNewStuff3/knewstuffcore_version.h:11:112:[m[K [01;36m[Knote: [m[K'[01m[K#pragma message: Deprecated header. Since 5.29, use #include <knewstuff_version.h> & KNEWSTUFF_VERSION instead[m[K'
   11 | #pragma message("Deprecated header. Since 5.29, use #include <knewstuff_version.h> & KNEWSTUFF_VERSION instead"[01;36m[K)[m[K
      |                                                                                                                [01;36m[K^[m[K
[ 69%] [32mBuilding CXX object libdiscover/backends/FwupdBackend/CMakeFiles/fwupd-backend.dir/FwupdTransaction.cpp.o[0m
[ 69%] Built target plasma-discover-update
[ 69%] [32mBuilding CXX object libdiscover/backends/FlatpakBackend/CMakeFiles/flatpak-backend.dir/FlatpakBackend.cpp.o[0m
[ 70%] [32mBuilding CXX object libdiscover/backends/FlatpakBackend/CMakeFiles/flatpak-backend.dir/FlatpakFetchDataJob.cpp.o[0m
[01m[K/build/discover-5.27.11/libdiscover/backends/FwupdBackend/FwupdResource.cpp:[m[K In member function '[01m[Kvoid FwupdResource::[01;32m[KsetReleaseDetails[m[K(FwupdRelease*)[m[K':
[01m[K/build/discover-5.27.11/libdiscover/backends/FwupdBackend/FwupdResource.cpp:164:37:[m[K [01;31m[Kerror: [m[K'[01m[Kfwupd_release_get_uri[m[K' was not declared in this scope; did you mean '[01m[Kfwupd_release_get_id[m[K'?
  164 |     m_updateURI = QString::fromUtf8([01;31m[Kfwupd_release_get_uri[m[K(release));
      |                                     [01;31m[K^~~~~~~~~~~~~~~~~~~~~[m[K
      |                                     [32m[Kfwupd_release_get_id[m[K
[ 71%] [32mBuilding CXX object libdiscover/backends/KNSBackend/CMakeFiles/kns-backend.dir/KNSTransaction.cpp.o[0m
[01m[K/build/discover-5.27.11/libdiscover/backends/FwupdBackend/FwupdResource.cpp:[m[K In member function '[01m[Kvoid FwupdResource::[01;32m[KsetDeviceDetails[m[K(FwupdDevice*)[m[K':
[01m[K/build/discover-5.27.11/libdiscover/backends/FwupdBackend/FwupdResource.cpp:170:50:[m[K [01;31m[Kerror: [m[K'[01m[KFWUPD_DEVICE_FLAG_ONLY_OFFLINE[m[K' was not declared in this scope; did you mean '[01m[KFWUPD_DEVICE_FLAG_END_OF_LIFE[m[K'?
  170 |     m_isOnlyOffline = fwupd_device_has_flag(dev, [01;31m[KFWUPD_DEVICE_FLAG_ONLY_OFFLINE[m[K);
      |                                                  [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                                  [32m[KFWUPD_DEVICE_FLAG_END_OF_LIFE[m[K
[01m[K/build/discover-5.27.11/libdiscover/backends/FwupdBackend/FwupdResource.cpp:185:40:[m[K [01;31m[Kerror: [m[K'[01m[Kfwupd_device_get_description[m[K' was not declared in this scope; did you mean '[01m[Kfwupd_release_get_description[m[K'?
  185 |     m_description = QString::fromUtf8(([01;31m[Kfwupd_device_get_description[m[K(dev)));
      |                                        [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                        [32m[Kfwupd_release_get_description[m[K
[ 72%] [34m[1mGenerating plasmauserfeedback.h, plasmauserfeedback.cpp[0m
[ 73%] [34m[1mGenerating discoversettings.h, discoversettings.cpp[0m
[ 73%] [34m[1mAutomatic RCC for resources.qrc[0m
[ 73%] [34m[1mGenerating plasmauserfeedback.moc[0m
[ 74%] [34m[1mGenerating discoversettings.moc[0m
make[2]: *** [libdiscover/backends/FwupdBackend/CMakeFiles/fwupd-backend.dir/build.make:96: libdiscover/backends/FwupdBackend/CMakeFiles/fwupd-backend.dir/FwupdResource.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 75%] [32mBuilding CXX object libdiscover/backends/FlatpakBackend/CMakeFiles/flatpak-backend.dir/FlatpakSourcesBackend.cpp.o[0m
[ 76%] [32mBuilding CXX object discover/CMakeFiles/plasma-discover.dir/plasma-discover_autogen/mocs_compilation.cpp.o[0m
[ 77%] [32mBuilding CXX object discover/CMakeFiles/plasma-discover.dir/discover_debug.cpp.o[0m
[ 78%] [32m[1mLinking CXX executable ../../../../bin/knsbackendtest[0m
[01m[K/build/discover-5.27.11/libdiscover/backends/FwupdBackend/FwupdBackend.cpp:[m[K In member function '[01m[KFwupdResource* FwupdBackend::[01;32m[KcreateApp[m[K(FwupdDevice*)[m[K':
[01m[K/build/discover-5.27.11/libdiscover/backends/FwupdBackend/FwupdBackend.cpp:201:45:[m[K [01;31m[Kerror: [m[K'[01m[Kfwupd_release_get_uri[m[K' was not declared in this scope; did you mean '[01m[Kfwupd_release_get_id[m[K'?
  201 |     const QUrl update_uri(QString::fromUtf8([01;31m[Kfwupd_release_get_uri[m[K(release)));
      |                                             [01;31m[K^~~~~~~~~~~~~~~~~~~~~[m[K
      |                                             [32m[Kfwupd_release_get_id[m[K
[01m[K/build/discover-5.27.11/libdiscover/backends/FwupdBackend/FwupdBackend.cpp:[m[K In member function '[01m[Kvoid FwupdBackend::[01;32m[KsetRemotes[m[K(GPtrArray*)[m[K':
[01m[K/build/discover-5.27.11/libdiscover/backends/FwupdBackend/FwupdBackend.cpp:326:14:[m[K [01;31m[Kerror: [m[K'[01m[Kfwupd_remote_get_enabled[m[K' was not declared in this scope; did you mean '[01m[Kfwupd_remote_get_title[m[K'?
  326 |         if (![01;31m[Kfwupd_remote_get_enabled[m[K(remote))
      |              [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |              [32m[Kfwupd_remote_get_title[m[K
[01m[K/build/discover-5.27.11/libdiscover/backends/FwupdBackend/FwupdBackend.cpp:334:59:[m[K [01;31m[Kerror: [m[Kcannot convert '[01m[KGCancellable*[m[K' to '[01m[KFwupdClientDownloadFlags[m[K'
  334 |         fwupd_client_refresh_remote_async(client, remote, [01;31m[Km_cancellable[m[K, fwupd_client_refresh_remote_cb, this);
      |                                                           [01;31m[K^~~~~~~~~~~~~[m[K
      |                                                           [01;31m[K|[m[K
      |                                                           [01;31m[KGCancellable*[m[K
In file included from [01m[K/nix/store/rclmjiyk4y3yf7hsghfwswh4kq9axbii-fwupd-2.0.1-dev/include/fwupd-3/libfwupd/fwupd-client-sync.h:9[m[K,
                 from [01m[K/nix/store/rclmjiyk4y3yf7hsghfwswh4kq9axbii-fwupd-2.0.1-dev/include/fwupd-3/fwupd.h:13[m[K,
                 from [01m[K/build/discover-5.27.11/libdiscover/backends/FwupdBackend/FwupdBackend.h:30[m[K,
                 from [01m[K/build/discover-5.27.11/libdiscover/backends/FwupdBackend/FwupdBackend.cpp:8[m[K:
[01m[K/nix/store/rclmjiyk4y3yf7hsghfwswh4kq9axbii-fwupd-2.0.1-dev/include/fwupd-3/libfwupd/fwupd-client.h:395:60:[m[K [01;36m[Knote: [m[K  initializing argument 3 of '[01m[Kvoid[01;32m[K fwupd_client_refresh_remote_async[m[K(FwupdClient*, FwupdRemote*, FwupdClientDownloadFlags, GCancellable*, GAsyncReadyCallback, gpointer)[m[K'
  395 |                                   [01;36m[KFwupdClientDownloadFlags download_flags[m[K,
      |                                   [01;36m[K~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~[m[K
[01m[K/build/discover-5.27.11/libdiscover/backends/FwupdBackend/FwupdTransaction.cpp:[m[K In member function '[01m[Kvoid FwupdTransaction::[01;32m[KfwupdInstall[m[K(const QString&)[m[K':
[01m[K/build/discover-5.27.11/libdiscover/backends/FwupdBackend/FwupdTransaction.cpp:87:72:[m[K [01;31m[Kerror: [m[K'[01m[KFWUPD_INSTALL_FLAG_OFFLINE[m[K' was not declared in this scope; did you mean '[01m[KFWUPD_INSTALL_FLAG_NONE[m[K'?
   87 |         install_flags = static_cast<FwupdInstallFlags>(install_flags | [01;31m[KFWUPD_INSTALL_FLAG_OFFLINE[m[K);
      |                                                                        [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                                                        [32m[KFWUPD_INSTALL_FLAG_NONE[m[K
make[2]: *** [libdiscover/backends/FwupdBackend/CMakeFiles/fwupd-backend.dir/build.make:124: libdiscover/backends/FwupdBackend/CMakeFiles/fwupd-backend.dir/FwupdTransaction.cpp.o] Error 1
[ 79%] Built target knsbackendtest
[ 79%] [32mBuilding CXX object discover/CMakeFiles/plasma-discover.dir/discoversettings.cpp.o[0m
[ 79%] [32mBuilding CXX object libdiscover/backends/FlatpakBackend/CMakeFiles/flatpak-backend.dir/FlatpakJobTransaction.cpp.o[0m
[ 80%] [32mBuilding CXX object libdiscover/backends/FlatpakBackend/CMakeFiles/flatpak-backend.dir/FlatpakTransactionThread.cpp.o[0m
[ 81%] [32mBuilding CXX object libdiscover/backends/FlatpakBackend/CMakeFiles/flatpak-backend.dir/FlatpakRefreshAppstreamMetadataJob.cpp.o[0m
make[2]: *** [libdiscover/backends/FwupdBackend/CMakeFiles/fwupd-backend.dir/build.make:110: libdiscover/backends/FwupdBackend/CMakeFiles/fwupd-backend.dir/FwupdBackend.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1047: libdiscover/backends/FwupdBackend/CMakeFiles/fwupd-backend.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 81%] [32mBuilding CXX object libdiscover/backends/FlatpakBackend/CMakeFiles/flatpak-backend.dir/FlatpakPermission.cpp.o[0m
[ 82%] [32mBuilding CXX object libdiscover/backends/FlatpakBackend/CMakeFiles/flatpak-backend.dir/flatpak-backend_autogen/EWIEGA46WW/qrc_resources.cpp.o[0m
[ 84%] [32mBuilding CXX object discover/CMakeFiles/plasma-discover.dir/plasmauserfeedback.cpp.o[0m
[ 85%] [32mBuilding CXX object discover/CMakeFiles/plasma-discover.dir/main.cpp.o[0m
[ 86%] [32m[1mLinking CXX shared module ../../../bin/kns-backend.so[0m
[ 87%] Built target kns-backend
[ 87%] [32mBuilding CXX object discover/CMakeFiles/plasma-discover.dir/DiscoverObject.cpp.o[0m
[ 88%] [32mBuilding CXX object discover/CMakeFiles/plasma-discover.dir/DiscoverDeclarativePlugin.cpp.o[0m
[ 89%] [32mBuilding CXX object discover/CMakeFiles/plasma-discover.dir/AbstractAppsModel.cpp.o[0m
[ 89%] [32mBuilding CXX object discover/CMakeFiles/plasma-discover.dir/OdrsAppsModel.cpp.o[0m
[ 90%] [32mBuilding CXX object discover/CMakeFiles/plasma-discover.dir/FeaturedModel.cpp.o[0m
[ 91%] [32mBuilding CXX object discover/CMakeFiles/plasma-discover.dir/PaginateModel.cpp.o[0m
[ 91%] [32mBuilding CXX object discover/CMakeFiles/plasma-discover.dir/UnityLauncher.cpp.o[0m
[01m[K/build/discover-5.27.11/libdiscover/backends/FlatpakBackend/FlatpakJobTransaction.cpp:[m[K In constructor '[01m[K{anonymous}::ThreadPool::[01;32m[KThreadPool[m[K()[m[K':
[01m[K/build/discover-5.27.11/libdiscover/backends/FlatpakBackend/FlatpakJobTransaction.cpp:31:32:[m[K [01;35m[Kwarning: [m[Ktype qualifiers ignored on cast result type [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wignored-qualifiers-Wignored-qualifiers]8;;[m[K]
   31 |         setMaxThreadCount(std::[01;35m[Kmake_signed_t<decltype(concurrency)>(concurrency)[m[K);
      |                                [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[ 92%] [32mBuilding CXX object discover/CMakeFiles/plasma-discover.dir/ReadFile.cpp.o[0m
[ 92%] [32mBuilding CXX object discover/CMakeFiles/plasma-discover.dir/PowerManagementInterface.cpp.o[0m
[ 93%] [32mBuilding CXX object discover/CMakeFiles/plasma-discover.dir/plasma-discover_autogen/EWIEGA46WW/qrc_resources.cpp.o[0m
[ 94%] [32m[1mLinking CXX shared module ../../../bin/flatpak-backend.so[0m
[ 95%] Built target flatpak-backend
[ 96%] [32m[1mLinking CXX executable ../bin/plasma-discover[0m
[ 97%] Built target plasma-discover
make: *** [Makefile:136: all] Error 2

```
## Additional context

This was broken in https://github.com/NixOS/nixpkgs/pull/351772 by fwupd update and listed in the PR review too. Before the PR it built just fine, i did a `git bisect` already.

Also: `kdePackages.discover` works fine. So if the "workaround" is simply dropping Qt5 discover, that'd work.

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.62, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/grimmauld/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/grimmauld/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/grimmauld/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/grimmauld/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/fxd5sw0bdnffmv4cvpj1rl6kvpz93xqq-lix-2.91.1/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
## Notify maintainers

@r-vdp pinging you, as your PR broke this (doesn't mean you need to fix this, but imo you should be aware of this)

@nyanloutre @ttuegel you are listed maintainers.

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359592
