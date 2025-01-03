From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klassy: init at 6.4.breeze6.4.0
Date: Fri, 03 Jan 2025 23:25:37 +0000
Message-ID: <318772.c2569929209@nixpkgs.nixlore.dev>
In-Reply-To: <318772@nixpkgs.nixlore.dev>
References: <318772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318772#issuecomment-2569929209
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting an error compiling with the latest unstable branch. It's been building fine until the last few branch updates.
```
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/cb7gckcwy1n2mv4r2qm812z9l7qhhphh-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/wcl1
f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/wcl1f2rm2skm3clfldfm2
3jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/doc/klassy -DCMAKE_INSTALL_INFODIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-q
t6-6.2.breeze6.2.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6
.2.1/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/sbin -DCMAKE_INS
TALL_BINDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_
FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/strip -DCMAKE_RANLIB=/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/ranlib -DCMAKE_AR=/nix/store/xc
n9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1 -DBUILD_QT5:BOOL=FALSE -DB
UILD_QT6:BOOL=TRUE -DQT_OPTIONAL_TOOLS_PATH=/nix/store/jkxqglm54v5vyl3xcqbaidv1q3nxxki7-qttools-6.8.1 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/jkxqglm54v5vyl3xcqbaidv1q3nxxki7-qttools-6.8.1 -DKDE_INSTALL_EXECROOTDIR=/nix/store/wcl1f2rm
2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1 -DKDE_INSTALL_BINDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/bin -DKDE_INSTALL_SBINDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.b
reeze6.2.1/sbin -DKDE_INSTALL_LIBDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/libexec -DKDE_INSTALL_
CMAKEPACKAGEDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/lib/cmake -DKDE_INSTALL_QTPLUGINDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/lib/qt-6/plugins -DKDE_INSTALL_PLUGI
NDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/lib/qt-6/plugins -DKDE_INSTALL_QMLDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/lib/qt-6/qml -DKDE_INSTALL_INCLUDEDIR=/nix/st
ore/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_SHAREDSTATEDIR=/com -DKDE_INSTALL_DATAROOTDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze
6.2.1/share -DKDE_INSTALL_DATADIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/doc/HTML -DKDE_
INSTALL_KCFGDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/kconf_update -DKDE_
INSTALL_KAPPTEMPLATESDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/kdevappwizard/templates -DKDE_INSTALL_KFILETEMPLATESDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/s
hare/kdevfiletemplates/templates -DKDE_INSTALL_KXMLGUIDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/kxmlgui5 -DKDE_INSTALL_KNOTIFYRCDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.
breeze6.2.1/share/knotifications6 -DKDE_INSTALL_ICONDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.
2.1/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/tem
plates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/applicatio
ns -DKDE_INSTALL_DESKTOPDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/mime/p
ackages -DKDE_INSTALL_METAINFODIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/appdata -DKDE_INSTALL_QTQCHDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/doc/qch -DK
DE_INSTALL_QCHDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/doc/qch -DKDE_INSTALL_MANDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/man -DKDE_INSTALL_INFODIR=/ni
x/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/wcl
1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSER
VICEDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/etc -DKDE_INSTALL_CONFDIR=
/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/etc/xdg/autostart -DKDE_INSTALL_LOGGINGCATEGORIESDIR=
/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/qlogging-categories6 -DKDE_INSTALL_SYSTEMDUNITDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/lib/systemd -DKDE_INSTALL_SYSTEM
DUSERUNITDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/systemd/user -DKDE_INSTALL_EXECROOTDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1 -DKDE_INSTALL_BINDIR=/nix/stor
e/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/bin -DKDE_INSTALL_SBINDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/sbin -DKDE_INSTALL_LIBDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-k
lassy-qt6-6.2.breeze6.2.1/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6
.2.1/lib/cmake -DKDE_INSTALL_QTPLUGINDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/lib/qt-6/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/lib/qt
-6/plugins -DKDE_INSTALL_QMLDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/lib/qt-6/qml -DKDE_INSTALL_INCLUDEDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/include -DKDE_INST
ALL_LOCALSTATEDIR=/var -DKDE_INSTALL_SHAREDSTATEDIR=/com -DKDE_INSTALL_DATAROOTDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share -DKDE_INSTALL_DATADIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klas
sy-qt6-6.2.breeze6.2.1/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6
.2.1/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/kconf_update -DKDE_INSTALL_KAPPTEMPLATESDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.
2.breeze6.2.1/share/kdevappwizard/templates -DKDE_INSTALL_KFILETEMPLATESDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/kdevfiletemplates/templates -DKDE_INSTALL_KXMLGUIDIR=/nix/store/wcl1f2rm2skm3
clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/kxmlgui5 -DKDE_INSTALL_KNOTIFYRCDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/knotifications6 -DKDE_INSTALL_ICONDIR=/nix/store/wcl1f2rm2skm3cl
fldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywp
p-klassy-qt6-6.2.breeze6.2.1/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klas
sy-qt6-6.2.breeze6.2.1/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6
-6.2.breeze6.2.1/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klas
sy-qt6-6.2.breeze6.2.1/share/appdata -DKDE_INSTALL_QTQCHDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/doc/qch -DKDE_INSTALL_QCHDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breez
e6.2.1/share/doc/qch -DKDE_INSTALL_MANDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/man -DKDE_INSTALL_INFODIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/info -DK
DE_INSTALL_DBUSDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/dbus-1/interfaces -
DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/sha
re/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/etc -DKDE_INSTALL_CONFDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/etc/xdg -DK
DE_INSTALL_AUTOSTARTDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/etc/xdg/autostart -DKDE_INSTALL_LOGGINGCATEGORIESDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/qlogg
ing-categories6 -DKDE_INSTALL_SYSTEMDUNITDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/lib/systemd -DKDE_INSTALL_SYSTEMDUSERUNITDIR=/nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1/share/systemd/user
-- The C compiler identification is GNU 14.2.1
-- The CXX compiler identification is GNU 14.2.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Looking for __GLIBC__
-- Looking for __GLIBC__ - found
-- Performing Test _OFFT_IS_64BIT
-- Performing Test _OFFT_IS_64BIT - Success
-- Performing Test HAVE_DATE_TIME
-- Performing Test HAVE_DATE_TIME - Success
Installing in /nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1. Run /build/source/build/prefix.sh to set the environment for klassy.
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
CMake Error at /nix/store/kfacgz2mdq6dfzpyiih9qq9x8n6cmail-qtdeclarative-6.8.1/lib/cmake/Qt6Qml/Qt6QmlFindQmlscInternal.cmake:33 (find_package):
  find_package called with invalid argument "6.2.breeze6.2.1"
Call Stack (most recent call first):
  /nix/store/kfacgz2mdq6dfzpyiih9qq9x8n6cmail-qtdeclarative-6.8.1/lib/cmake/Qt6Qml/Qt6QmlConfig.cmake:143 (include)
  /nix/store/38cffsqqx823crf1i4bcf6zz1qz1hgpd-cmake-3.30.5/share/cmake-3.30/Modules/CMakeFindDependencyMacro.cmake:76 (find_package)
  /nix/store/78w6xl4kgg3d5dmskc9f0j14h34ij52r-kconfig-6.9.0-dev/lib/cmake/KF6Config/KF6ConfigConfig.cmake:43 (find_dependency)
  /nix/store/38cffsqqx823crf1i4bcf6zz1qz1hgpd-cmake-3.30.5/share/cmake-3.30/Modules/CMakeFindDependencyMacro.cmake:76 (find_package)
  /nix/store/db4phzxvjj92jri5nlvrqskygjmdngcl-kcolorscheme-6.9.0-dev/lib/cmake/KF6ColorScheme/KF6ColorSchemeConfig.cmake:31 (find_dependency)
  /nix/store/38cffsqqx823crf1i4bcf6zz1qz1hgpd-cmake-3.30.5/share/cmake-3.30/Modules/CMakeFindDependencyMacro.cmake:76 (find_package)
  /nix/store/8rg12x2ipq0w0cif6xxls92z0gicsx7z-frameworkintegration-6.9.0-dev/lib/cmake/KF6FrameworkIntegration/KF6FrameworkIntegrationConfig.cmake:28 (find_dependency)
  CMakeLists.txt:119 (find_package)
  CMakeLists.txt:199 (build_Qt6)
-- Found OpenGL: /nix/store/5mb70vg3kdzkyn0zqdgm4f87mdi0yi4i-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found XKB: /nix/store/4fgxx1rc4x9vzzylyd192nkzb2ahva1p-libxkbcommon-1.7.0/lib/libxkbcommon.so (Required is at least version "0.5.0")
-- Found WrapVulkanHeaders: /nix/store/f5dicrmb7wm0xzs9zqwmdl53y6vzh7kq-vulkan-headers-1.3.296.0/include
-- Found KF6CoreAddons: /nix/store/09fpbvxqkgz46r2h63mbh1fy2b1s9c1n-kcoreaddons-6.9.0-dev/lib/cmake/KF6CoreAddons/KF6CoreAddonsConfig.cmake (found version "6.9.0")
-- Found KF6ColorScheme: /nix/store/db4phzxvjj92jri5nlvrqskygjmdngcl-kcolorscheme-6.9.0-dev/lib/cmake/KF6ColorScheme/KF6ColorSchemeConfig.cmake (found version "6.9.0")
-- Found KF6Config: /nix/store/78w6xl4kgg3d5dmskc9f0j14h34ij52r-kconfig-6.9.0-dev/lib/cmake/KF6Config/KF6ConfigConfig.cmake (found version "6.9.0")
-- Found KF6GuiAddons: /nix/store/9fv9wqw4rbsrrj7x7s56nq0j5x6qwrfb-kguiaddons-6.9.0-dev/lib/cmake/KF6GuiAddons/KF6GuiAddonsConfig.cmake (found version "6.9.0")
-- Found Gettext: /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge (found version "0.22.5")
-- Found KF6I18n: /nix/store/sgr0ydkaakcknp0zx7s8bqkr7arb94rv-ki18n-6.9.0-dev/lib/cmake/KF6I18n/KF6I18nConfig.cmake (found version "6.9.0")
-- Found KF6IconThemes: /nix/store/xk5gd4blpp2dl68s4v8njf0xcc41hmam-kiconthemes-6.9.0-dev/lib/cmake/KF6IconThemes/KF6IconThemesConfig.cmake (found version "6.9.0")
-- Found X11: /nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1/include
-- Looking for XOpenDisplay in /nix/store/nlqind4szw3amcmhgy4pd2n0894558gg-libX11-1.8.10/lib/libX11.so;/nix/store/r87iqz07igmwfvb12mgr6rmpb6353ys4-libXext-1.3.6/lib/libXext.so
-- Looking for XOpenDisplay in /nix/store/nlqind4szw3amcmhgy4pd2n0894558gg-libX11-1.8.10/lib/libX11.so;/nix/store/r87iqz07igmwfvb12mgr6rmpb6353ys4-libXext-1.3.6/lib/libXext.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Found KF6WindowSystem: /nix/store/ia94jsximdwcq4i8lc3g8n3nnm3cr6vp-kwindowsystem-6.9.0-dev/lib/cmake/KF6WindowSystem/KF6WindowSystemConfig.cmake (found version "6.9.0")
-- Found KF6: success (found suitable version "6.9.0", minimum required is "6.2.0") found components: CoreAddons ColorScheme Config GuiAddons I18n IconThemes WindowSystem
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
Installing in /nix/store/wcl1f2rm2skm3clfldfm23jidkx9ywpp-klassy-qt6-6.2.breeze6.2.1. Run /build/source/build/prefix.sh to set the environment for klassy.
-- The following OPTIONAL packages have been found:
 * Qt6DBusTools (required version >= 6.8.1)
 * Qt6DBus (required version >= 6.6.0)
 * Qt6WidgetsTools (required version >= 6.8.1)
 * OpenGL
 * Vulkan
 * KF6FrameworkIntegration (required version >= 6.2.0), KF6 Framework Integration, <https://projects.kde.org/projects/frameworks/frameworkintegration>
   Required to use KStyle convenience functionalities in style
 * Qt6Svg (required version >= 6.6.0)
 * Qt6Xml (required version >= 6.6.0)
 * Qt6QmlTools (required version >= 6.8.1)
 * XKB (required version >= 0.5.0), XKB API common to servers and clients., <http://xkbcommon.org>
 * WrapVulkanHeaders
 * Qt6GuiTools (required version >= 6.8.1)
 * Qt6CoreTools

-- The following REQUIRED packages have been found:

 * ECM (required version >= 5.102.0)
 * KF6KCMUtils (required version >= 6.2.0), Helps create configuration modules
   KCMUtils used for the configuration modules or the decoration and Qt Style
 * KF6CoreAddons (required version >= 6.2.0)
 * KF6ColorScheme (required version >= 6.2.0)
 * KF6Config (required version >= 6.2.0)
 * KF6GuiAddons (required version >= 6.2.0)
 * Gettext
 * KF6I18n (required version >= 6.2.0)
 * KF6IconThemes (required version >= 6.2.0)
 * KF6WindowSystem (required version >= 6.2.0)
 * KF6 (required version >= 6.2.0)
 * Qt6Quick (required version >= 6.6.0)
 * KF6KirigamiPlatform (required version >= 6.2.0)
 * KDecoration2
 * Qt6

-- The following OPTIONAL packages have not been found:

 * PkgConfig
 * Git

-- Configuring incomplete, errors occurred!
```
