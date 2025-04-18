From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kdePackages: Gear 24.12 -> 25.04, assorted cleanups
Date: Fri, 18 Apr 2025 07:47:24 +0000
Message-ID: <399446.c2814847839@nixpkgs.nixlore.dev>
In-Reply-To: <399446@nixpkgs.nixlore.dev>
References: <399446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399446#issuecomment-2814847839
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logs for `messagelib`:
```log
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/d17qrzkmwxppgslw4q3qsqdivjfa150n-messagelib-25.04.0.tar.xz
source root is messagelib-25.04.0
setting SOURCE_DATE_EPOCH to timestamp 1743996535 of file "messagelib-25.04.0/webengineviewer/src/widgets/zoomactionmenu.h"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/doc/Messagelib -DCMAKE_INSTALL_INFODIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/k2bp7k9mjs8f03f1x29inld9kwwkp4b2-messagelib-25.04.0-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/f0m6caffiykyvsjim9376a3hx2yj2ghj-gcc-wrapper-14.2.1.20250322/bin/strip -DCMAKE_RANLIB=/nix/store/f0m6caffiykyvsjim9376a3hx2yj2ghj-gcc-wrapper-14.2.1.20250322/bin/ranlib -DCMAKE_AR=/nix/store/f0m6caffiykyvsjim9376a3hx2yj2ghj-gcc-wrapper-14.2.1.20250322/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0 -DQT_MAJOR_VERSION=6 -DKDE_INSTALL_EXECROOTDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0 -DKDE_INSTALL_BINDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/bin -DKDE_INSTALL_SBINDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/sbin -DKDE_INSTALL_LIBDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/k2bp7k9mjs8f03f1x29inld9kwwkp4b2-messagelib-25.04.0-dev/lib/cmake -DKDE_INSTALL_QTPLUGINDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/lib/qt-6/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/lib/qt-6/plugins -DKDE_INSTALL_QMLDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/lib/qt-6/qml -DKDE_INSTALL_INCLUDEDIR=/nix/store/k2bp7k9mjs8f03f1x29inld9kwwkp4b2-messagelib-25.04.0-dev/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_SHAREDSTATEDIR=/com -DKDE_INSTALL_DATAROOTDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share -DKDE_INSTALL_DATADIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/kconf_update -DKDE_INSTALL_KAPPTEMPLATESDIR=/nix/store/k2bp7k9mjs8f03f1x29inld9kwwkp4b2-messagelib-25.04.0-dev/share/kdevappwizard/templates -DKDE_INSTALL_KFILETEMPLATESDIR=/nix/store/k2bp7k9mjs8f03f1x29inld9kwwkp4b2-messagelib-25.04.0-dev/share/kdevfiletemplates/templates -DKDE_INSTALL_KXMLGUIDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/kxmlgui5 -DKDE_INSTALL_KNOTIFYRCDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/knotifications6 -DKDE_INSTALL_ICONDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/appdata -DKDE_INSTALL_QTQCHDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/doc/qch -DKDE_INSTALL_QCHDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/doc/qch -DKDE_INSTALL_MANDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/man -DKDE_INSTALL_INFODIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/etc -DKDE_INSTALL_CONFDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/etc/xdg/autostart -DKDE_INSTALL_LOGGINGCATEGORIESDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/qlogging-categories6 -DKDE_INSTALL_SYSTEMDUNITDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/lib/systemd -DKDE_INSTALL_SYSTEMDUSERUNITDIR=/nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0/share/systemd/user -DPROTOC_EXE=/nix/store/s0521fkq7z9lycdgal6y7g726vz5d6zk-protobuf-29.4/bin/protoc -DProtobuf_PROTOC_EXE=/nix/store/s0521fkq7z9lycdgal6y7g726vz5d6zk-protobuf-29.4/bin/protoc -DProtobuf_PROTOC_EXECUTABLE=/nix/store/s0521fkq7z9lycdgal6y7g726vz5d6zk-protobuf-29.4/bin/protoc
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
Installing in /nix/store/z9cm1izx6rg9wd01hg3bg2p0w7z9kmpd-messagelib-25.04.0. Run /build/messagelib-25.04.0/build/prefix.sh to set the environment for Messagelib.
-- Looking for __GLIBC__
-- Looking for __GLIBC__ - found
-- Performing Test _OFFT_IS_64BIT
-- Performing Test _OFFT_IS_64BIT - Success
-- Performing Test HAVE_DATE_TIME
-- Performing Test HAVE_DATE_TIME - Success
CMake Warning (dev) at /nix/store/1sqmw2yb1m5cxy5dd6hg92yrq2jvi1xv-extra-cmake-modules-6.13.0/share/ECM/kde-modules/KDEClangFormat.cmake:109 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
Call Stack (most recent call first):
  CMakeLists.txt:65 (kde_clang_format)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Python3: /nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/bin/python3.12 (found version "3.12.9") found components: Interpreter
-- Could NOT find ReuseTool (missing: REUSETOOL_EXECUTABLE) 
CMake Warning at /nix/store/1sqmw2yb1m5cxy5dd6hg92yrq2jvi1xv-extra-cmake-modules-6.13.0/share/ECM/modules/ECMCheckOutboundLicense.cmake:86 (message):
  Reuse tool not found, skipping test generation
Call Stack (most recent call first):
  CMakeLists.txt:73 (include)


-- Skipping execution of outbound license tests.
-- Found OpenGL: /nix/store/sq50878z0rdxwdyjw3fvbgf6wkpcnpcp-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/xwhkngnns6ax8fgl7igdd6pqwkav9n5b-vulkan-headers-1.4.309.0/include
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found Cups: /nix/store/y7gsczfhb18x1pvzhzzz9hw89vdqncck-cups-2.4.11-lib/lib/libcups.so (found version "2.4.11")
-- Found Gettext: /nix/store/c8d2fyykvq7pyjh6mmwvpfwyx7i6amx5-gettext-0.22.5/bin/msgmerge (found version "0.22.5")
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
-- Found OpenSSL: /nix/store/yss7dszbr0pz3zqym0kf167rh71l870m-openssl-3.4.1/lib/libcrypto.so (found suitable version "3.4.1", minimum required is "3.0.0")
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
-- The following OPTIONAL packages have been found:

 * Python3
   Required to run tests of module ECMCheckOutboundLicense
 * OpenGL
 * Qt6Test (required version >= 6.7.0)
 * Cups
 * Qt6PrintSupport (required version >= 6.7.0)
 * Qt6WebEngineCoreTools (required version >= 6.9.0)
 * Qt6QuickTools (required version >= 6.9.0)
 * Qt6WebEngineWidgets (required version >= 6.7.0)
 * Qt6QmlTools (required version >= 6.9.0)
 * Qt6DBusTools (required version >= 6.9.0)
 * WrapVulkanHeaders
 * Qt6CoreTools (required version >= 6.9.0)
 * Qt6GuiTools (required version >= 6.9.0)
 * Qt6WidgetsTools (required version >= 6.9.0)
 * Inotify
   Filesystem alteration notifications using inotify

-- The following REQUIRED packages have been found:

 * Qt6 (required version >= 6.7.0)
 * KF6NewStuff (required version >= 6.9.0)
 * KF6Archive (required version >= 6.9.0)
 * Gettext
 * KF6I18n (required version >= 6.13.0)
 * KF6IconThemes (required version >= 6.9.0)
 * KF6Completion (required version >= 6.13.0)
 * KF6ItemViews (required version >= 6.13.0)
 * KF6JobWidgets (required version >= 6.13.0)
 * KF6Service (required version >= 6.9.0)
 * KF6Sonnet (required version >= 6.13.0)
 * KF6TextWidgets (required version >= 6.9.0)
 * KF6WidgetsAddons (required version >= 6.9.0)
 * KF6SyntaxHighlighting (required version >= 6.9.0)
 * KF6GuiAddons (required version >= 6.9.0)
 * KF6Notifications (required version >= 6.9.0)
 * KF6ColorScheme (required version >= 6.9.0)
 * ECM (required version >= 6.9.0)
 * KF6Config (required version >= 6.9.0)
 * KF6CoreAddons (required version >= 6.9.0)
 * KF6XmlGui (required version >= 6.9.0)
 * Qt6Gui (required version >= 6.7.0)
 * Qt6Network (required version >= 6.7.0)
 * Qt6Widgets (required version >= 6.7.0)
 * KPim6Akonadi (required version >= 6.4.0)
 * KF6Contacts (required version >= 6.9.0)
 * KF6TextTemplate
 * KPim6GrantleeTheme (required version >= 6.4.0)
 * KPim6Gravatar (required version >= 6.4.0)
 * KPim6IdentityManagementWidgets (required version >= 6.4.0)
 * Gpgmepp (required version >= 1.23.2)
 * QGpgmeQt6 (required version >= 1.23.2)
 * KPim6Libkleo (required version >= 6.4.0)
 * KPim6MailTransport (required version >= 6.4.0)
 * KPim6Mbox (required version >= 6.4.0)
 * KF6Codecs (required version >= 6.9.0)
 * KPim6AkonadiContactWidgets (required version >= 6.4.0)
 * KF6KIO (required version >= 6.9.0)
 * KPim6Mime (required version >= 6.4.0)
 * KPim6PimCommonAkonadi (required version >= 6.4.0)
 * KPim6TextEdit (required version >= 6.4.0)
 * KPim6Libkdepim (required version >= 6.4.0)
 * KF6TextEditTextToSpeech (required version >= 1.5.4)
 * KF6TextAutoCorrectionWidgets (required version >= 1.5.4)
 * KF6TextUtils (required version >= 1.5.4)
 * KF6TextCustomEditor (required version >= 1.5.4)
 * KF6TextAddonsWidgets (required version >= 1.5.4)
 * KPim6AkonadiMime (required version >= 6.4.0)
 * KF6CalendarCore (required version >= 6.9.0)
 * KPim6AkonadiSearch (required version >= 6.4.0), The Akonadi Search libraries, <https://invent.kde.org/pim/akonadi-search>
   Provides search capabilities in KMail and Akonadi
 * OpenSSL (required version >= 3.0.0)

-- The following features have been disabled:

 * SPDX_LICENSE_TESTING, Automatic license testing based on SPDX definitions (requires reuse tool)
 * QCH, API documentation in QCH format (for e.g. Qt Assistant, Qt Creator & KDevelop)

-- The following OPTIONAL packages have not been found:

 * ReuseTool
   Required to run tests of module ECMCheckOutboundLicense

-- Configuring done (9.8s)
CMake Error at messageviewer/src/CMakeLists.txt:396 (target_link_libraries):
  Target "KPim6MessageViewer" links to:

    KPim6::Mbox

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.



-- Generating done (0.2s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    PROTOC_EXE
    Protobuf_PROTOC_EXE
    Protobuf_PROTOC_EXECUTABLE


CMake Generate step failed.  Build files cannot be regenerated correctly.

```
Logs for `mimetreeparser`:
```log
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/n0spqqn24khzhfm85fxvxdi4jp5zykqc-mimetreeparser-25.04.0.tar.xz
source root is mimetreeparser-25.04.0
setting SOURCE_DATE_EPOCH to timestamp 1743996541 of file "mimetreeparser-25.04.0/src/widgets/messageviewerwindow.h"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/doc/MimeTreeParserNG -DCMAKE_INSTALL_INFODIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/k5yx5yaih5a3y6ivbvhjz1f5gxnbrkyb-mimetreeparser-25.04.0-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/f0m6caffiykyvsjim9376a3hx2yj2ghj-gcc-wrapper-14.2.1.20250322/bin/strip -DCMAKE_RANLIB=/nix/store/f0m6caffiykyvsjim9376a3hx2yj2ghj-gcc-wrapper-14.2.1.20250322/bin/ranlib -DCMAKE_AR=/nix/store/f0m6caffiykyvsjim9376a3hx2yj2ghj-gcc-wrapper-14.2.1.20250322/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0 -DQT_MAJOR_VERSION=6 -DKDE_INSTALL_EXECROOTDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0 -DKDE_INSTALL_BINDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/bin -DKDE_INSTALL_SBINDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/sbin -DKDE_INSTALL_LIBDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/k5yx5yaih5a3y6ivbvhjz1f5gxnbrkyb-mimetreeparser-25.04.0-dev/lib/cmake -DKDE_INSTALL_QTPLUGINDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/lib/qt-6/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/lib/qt-6/plugins -DKDE_INSTALL_QMLDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/lib/qt-6/qml -DKDE_INSTALL_INCLUDEDIR=/nix/store/k5yx5yaih5a3y6ivbvhjz1f5gxnbrkyb-mimetreeparser-25.04.0-dev/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_SHAREDSTATEDIR=/com -DKDE_INSTALL_DATAROOTDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share -DKDE_INSTALL_DATADIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/kconf_update -DKDE_INSTALL_KAPPTEMPLATESDIR=/nix/store/k5yx5yaih5a3y6ivbvhjz1f5gxnbrkyb-mimetreeparser-25.04.0-dev/share/kdevappwizard/templates -DKDE_INSTALL_KFILETEMPLATESDIR=/nix/store/k5yx5yaih5a3y6ivbvhjz1f5gxnbrkyb-mimetreeparser-25.04.0-dev/share/kdevfiletemplates/templates -DKDE_INSTALL_KXMLGUIDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/kxmlgui5 -DKDE_INSTALL_KNOTIFYRCDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/knotifications6 -DKDE_INSTALL_ICONDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/appdata -DKDE_INSTALL_QTQCHDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/doc/qch -DKDE_INSTALL_QCHDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/doc/qch -DKDE_INSTALL_MANDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/man -DKDE_INSTALL_INFODIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/etc -DKDE_INSTALL_CONFDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/etc/xdg/autostart -DKDE_INSTALL_LOGGINGCATEGORIESDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/qlogging-categories6 -DKDE_INSTALL_SYSTEMDUNITDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/lib/systemd -DKDE_INSTALL_SYSTEMDUSERUNITDIR=/nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0/share/systemd/user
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
Installing in /nix/store/jyynpnxqq8i01vdjagk20hspxmksp0y9-mimetreeparser-25.04.0. Run /build/mimetreeparser-25.04.0/build/prefix.sh to set the environment for MimeTreeParserNG.
-- Looking for __GLIBC__
-- Looking for __GLIBC__ - found
-- Performing Test _OFFT_IS_64BIT
-- Performing Test _OFFT_IS_64BIT - Success
-- Performing Test HAVE_DATE_TIME
-- Performing Test HAVE_DATE_TIME - Success
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
CMake Warning (dev) at /nix/store/1sqmw2yb1m5cxy5dd6hg92yrq2jvi1xv-extra-cmake-modules-6.13.0/share/ECM/kde-modules/KDEClangFormat.cmake:109 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
Call Stack (most recent call first):
  CMakeLists.txt:39 (kde_clang_format)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Python3: /nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/bin/python3.12 (found version "3.12.9") found components: Interpreter
-- Could NOT find ReuseTool (missing: REUSETOOL_EXECUTABLE) 
CMake Warning at /nix/store/1sqmw2yb1m5cxy5dd6hg92yrq2jvi1xv-extra-cmake-modules-6.13.0/share/ECM/modules/ECMCheckOutboundLicense.cmake:86 (message):
  Reuse tool not found, skipping test generation
Call Stack (most recent call first):
  CMakeLists.txt:47 (include)


-- Skipping execution of outbound license tests.
-- Found OpenGL: /nix/store/sq50878z0rdxwdyjw3fvbgf6wkpcnpcp-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/xwhkngnns6ax8fgl7igdd6pqwkav9n5b-vulkan-headers-1.4.309.0/include
-- Found Cups: /nix/store/y7gsczfhb18x1pvzhzzz9hw89vdqncck-cups-2.4.11-lib/lib/libcups.so (found version "2.4.11")
-- Found Gettext: /nix/store/c8d2fyykvq7pyjh6mmwvpfwyx7i6amx5-gettext-0.22.5/bin/msgmerge (found version "0.22.5")
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
CMake Warning (dev) at /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/lib/cmake/Qt6Core/Qt6CoreMacros.cmake:3392 (message):
  Qt policy QTP0004 is not set: You need qmldir files for each extra
  directory that contains .qml files for your module.  Check
  https://doc.qt.io/qt-6/qt-cmake-policy-qtp0004.html for policy details.
  Use the qt_policy command to set the policy and suppress this warning.

Call Stack (most recent call first):
  /nix/store/k051a6s5x63nln5yif7rkr1rjk1cd1x4-qtdeclarative-6.9.0/lib/cmake/Qt6Qml/Qt6QmlMacros.cmake:3503 (__qt_internal_setup_policy)
  /nix/store/1sqmw2yb1m5cxy5dd6hg92yrq2jvi1xv-extra-cmake-modules-6.13.0/share/ECM/modules/ECMQmlModule6.cmake:149 (qt6_target_qml_sources)
  src/quick/CMakeLists.txt:25 (ecm_target_qml_sources)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- The following OPTIONAL packages have been found:

 * Qt6Qml
 * Python3
   Required to run tests of module ECMCheckOutboundLicense
 * OpenGL
 * Qt6DBusTools (required version >= 6.9.0)
 * Cups
 * KF6WidgetsAddons (required version >= 6.9.0)
 * Qt6QmlTools (required version >= 6.9.0)
 * Qt6QuickTools (required version >= 6.9.0)
 * WrapVulkanHeaders
 * Qt6Quick (required version >= 6.7.0)
 * Qt6CoreTools (required version >= 6.9.0)
 * Qt6GuiTools (required version >= 6.9.0)
 * Qt6WidgetsTools (required version >= 6.9.0)
 * Qt6Widgets (required version >= 6.7.0)

-- The following REQUIRED packages have been found:

 * ECM (required version >= 6.9.0)
 * Qt6PrintSupport (required version >= 6.7.0)
 * Gettext
 * KF6I18n (required version >= 6.9.0)
 * Qt6Gui (required version >= 6.6.0)
 * KF6CalendarCore (required version >= 6.9.0)
 * Qt6Core (required version >= 6.7.0)
 * KPim6Mime (required version >= 6.4.0)
 * KPim6Mbox (required version >= 6.4.0)
 * KPim6Libkleo (required version >= 6.4.0)
 * Gpgmepp (required version >= 1.23.2)

-- The following features have been disabled:

 * SPDX_LICENSE_TESTING, Automatic license testing based on SPDX definitions (requires reuse tool)
 * QCH, API documentation in QCH format (for e.g. Qt Assistant, Qt Creator & KDevelop)

-- The following OPTIONAL packages have not been found:

 * ReuseTool
   Required to run tests of module ECMCheckOutboundLicense

-- Configuring done (4.6s)
CMake Error at src/core/CMakeLists.txt:68 (target_link_libraries):
  Target "KPim6MimeTreeParserCore" links to:

    KPim6::Mbox

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.



-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY


CMake Generate step failed.  Build files cannot be regenerated correctly.

```
`digikam` also failed, but it takes 50 minutes to fail and I accidentally deleted the build logs when I tried to rebuild it :/
