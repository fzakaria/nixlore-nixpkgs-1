From: "jjpe" <jjpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: corectrl fails to build
Date: Fri, 15 Dec 2023 06:02:43 +0000
Message-ID: <274374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274374
X-GitHub-Login: jjpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open a `nix-shell -p corectrl`

### Expected behavior
I expected the package to build successfully, then be available for use.

### Screenshots
N/A

### Additional context
Error output:
```
[j@lear:~]$ nix-shell -p corectrl
this derivation will be built:
  /nix/store/kn76g0z6hq0x4zkvg9r35pz8xw7r26lw-corectrl-1.3.6.drv
building '/nix/store/kn76g0z6hq0x4zkvg9r35pz8xw7r26lw-corectrl-1.3.6.drv'...
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/ifkjdvyf3w3pn0ii7d4lq6440la5ikz4-source
source root is source
Running phase: patchPhase
applying patch /nix/store/4rw46jvjqvq8xdb8w3darzdgcp49c6ib-polkit-dir.patch
patching file src/helper/CMakeLists.txt
Hunk #1 succeeded at 22 with fuzz 2.
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/doc/CoreCtrl -DCMAKE_INSTALL_INFODIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/include -DCMAKE_INSTALL_SBINDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/ranlib -DCMAKE_AR=/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6 -DWITH_PCI_IDS_PATH=/nix/store/lpfny3f9ng3k9alrvc2iv9gah0jcxhd4-hwdata-0.376/share/hwdata/pci.ids -DINSTALL_DBUS_FILES_IN_PREFIX=true -DPOLKIT_POLICY_INSTALL_DIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/polkit-1/actions -DKDE_INSTALL_EXECROOTDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6 -DKDE_INSTALL_BINDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/bin -DKDE_INSTALL_SBINDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/sbin -DKDE_INSTALL_LIBDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/lib/cmake -DKDE_INSTALL_INCLUDEDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_DATAROOTDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share -DKDE_INSTALL_DATADIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/kconf_update -DKDE_INSTALL_KSERVICES5DIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/kservices5 -DKDE_INSTALL_KSERVICETYPES5DIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/kservicetypes5 -DKDE_INSTALL_KXMLGUI5DIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/kxmlgui5 -DKDE_INSTALL_KNOTIFY5RCDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/knotifications5 -DKDE_INSTALL_ICONDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/appdata -DKDE_INSTALL_MANDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/man -DKDE_INSTALL_INFODIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/etc -DKDE_INSTALL_CONFDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/etc/xdg/autostart -DKDE_INSTALL_QTPLUGINDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/lib/qt-5.15.11/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/lib/qt-5.15.11/plugins -DKDE_INSTALL_QMLDIR=/nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/lib/qt-5.15.11/qml 
CMake Deprecation Warning at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.


-- The CXX compiler identification is GNU 12.3.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found PkgConfig: /nix/store/1nvm1a9a9mlwyy7d0hapkzchxgjgpw19-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2") 
-- Checking for module 'botan-2'
--   Found botan-2, version 2.19.3
Using bundled fmt library
Using bundled pugixml library
Using bundled units library
Using bundled easyloggingpp library
D-Bus files will be installed into /nix/store/vsl3simpwx4vs8i3ci9bc6mz8v1zccy9-corectrl-1.3.6/share/dbus-1
-- Checking for module 'polkit-gobject-1'
--   Found polkit-gobject-1, version 123
Package libselinux was not found in the pkg-config search path.
Perhaps you should add the directory containing `libselinux.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libselinux', required by 'gio-2.0', not found
Package libselinux was not found in the pkg-config search path.
Perhaps you should add the directory containing `libselinux.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libselinux', required by 'gio-2.0', not found
Package libselinux was not found in the pkg-config search path.
Perhaps you should add the directory containing `libselinux.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libselinux', required by 'gio-2.0', not found
Package libselinux was not found in the pkg-config search path.
Perhaps you should add the directory containing `libselinux.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libselinux', required by 'gio-2.0', not found
-- Configuring done (0.5s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_C_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    KDE_INSTALL_APPDIR
    KDE_INSTALL_AUTOSTARTDIR
    KDE_INSTALL_BINDIR
    KDE_INSTALL_CMAKEPACKAGEDIR
    KDE_INSTALL_CONFDIR
    KDE_INSTALL_DATADIR
    KDE_INSTALL_DATAROOTDIR
    KDE_INSTALL_DBUSDIR
    KDE_INSTALL_DBUSINTERFACEDIR
    KDE_INSTALL_DBUSSERVICEDIR
    KDE_INSTALL_DBUSSYSTEMSERVICEDIR
    KDE_INSTALL_DESKTOPDIR
    KDE_INSTALL_DOCBUNDLEDIR
    KDE_INSTALL_EXECROOTDIR
    KDE_INSTALL_ICONDIR
    KDE_INSTALL_INCLUDEDIR
    KDE_INSTALL_INFODIR
    KDE_INSTALL_KCFGDIR
    KDE_INSTALL_KCONFUPDATEDIR
    KDE_INSTALL_KNOTIFY5RCDIR
    KDE_INSTALL_KSERVICES5DIR
    KDE_INSTALL_KSERVICETYPES5DIR
    KDE_INSTALL_KXMLGUI5DIR
    KDE_INSTALL_LIBDIR
    KDE_INSTALL_LIBEXECDIR
    KDE_INSTALL_LOCALEDIR
    KDE_INSTALL_LOCALSTATEDIR
    KDE_INSTALL_MANDIR
    KDE_INSTALL_METAINFODIR
    KDE_INSTALL_MIMEDIR
    KDE_INSTALL_PLUGINDIR
    KDE_INSTALL_QMLDIR
    KDE_INSTALL_QTPLUGINDIR
    KDE_INSTALL_SBINDIR
    KDE_INSTALL_SOUNDDIR
    KDE_INSTALL_SYSCONFDIR
    KDE_INSTALL_TEMPLATEDIR
    KDE_INSTALL_WALLPAPERDIR


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j32 SHELL=/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash
[  0%] Automatic MOC for target corectrl_lib
[  1%] Automatic MOC for target corectrl_helper
[  2%] Automatic MOC for target corectrl_helperkiller
[  2%] Built target corectrl_helperkiller_autogen
[  3%] Building CXX object src/helper/CMakeFiles/corectrl_helperkiller.dir/helperkiller.cpp.o
[  3%] Building CXX object src/helper/CMakeFiles/corectrl_helperkiller.dir/corectrl_helperkiller_autogen/mocs_compilation.cpp.o
[  3%] Building CXX object src/helper/CMakeFiles/corectrl_helperkiller.dir/__/__/3rdparty/fmt/src/format.cc.o
[  3%] Building CXX object src/helper/CMakeFiles/corectrl_helperkiller.dir/__/__/3rdparty/easyloggingpp/easylogging++.cc.o
[  4%] Building CXX object src/helper/CMakeFiles/corectrl_helperkiller.dir/polkit.cpp.o
[  4%] Building CXX object src/helper/CMakeFiles/corectrl_helperkiller.dir/__/__/3rdparty/pugixml/pugixml.cpp.o
[  4%] Built target corectrl_helper_autogen
[  5%] Building CXX object src/helper/CMakeFiles/corectrl_helper.dir/polkit.cpp.o
[  5%] Building CXX object src/helper/CMakeFiles/corectrl_helper.dir/__/common/fileutils.cpp.o
[  5%] Building CXX object src/helper/CMakeFiles/corectrl_helper.dir/__/__/3rdparty/easyloggingpp/easylogging++.cc.o
[  6%] Building CXX object src/helper/CMakeFiles/corectrl_helper.dir/__/common/stringutils.cpp.o
[  6%] Building CXX object src/helper/CMakeFiles/corectrl_helper.dir/helper.cpp.o
[  6%] Building CXX object src/helper/CMakeFiles/corectrl_helper.dir/__/common/cryptolayer.cpp.o
[  6%] Building CXX object src/helper/CMakeFiles/corectrl_helper.dir/corectrl_helper_autogen/mocs_compilation.cpp.o
[  7%] Building CXX object src/helper/CMakeFiles/corectrl_helper.dir/__/__/3rdparty/pugixml/pugixml.cpp.o
[  7%] Building CXX object src/helper/CMakeFiles/corectrl_helper.dir/__/__/3rdparty/fmt/src/format.cc.o
[  8%] Building CXX object src/helper/CMakeFiles/corectrl_helper.dir/pmon/procpidsolver.cpp.o
[  8%] Building CXX object src/helper/CMakeFiles/corectrl_helper.dir/pmon/processmonitor.cpp.o
[  8%] Building CXX object src/helper/CMakeFiles/corectrl_helper.dir/pmon/nlprocexecsocket.cpp.o
[  8%] Building CXX object src/helper/CMakeFiles/corectrl_helper.dir/pmon/nlprocexecmonitor.cpp.o
[  9%] Building CXX object src/helper/CMakeFiles/corectrl_helper.dir/pmon/processregistry.cpp.o
[  9%] Building CXX object src/helper/CMakeFiles/corectrl_helper.dir/pmon/appregistry.cpp.o
[  9%] Building CXX object src/helper/CMakeFiles/corectrl_helper.dir/pmon/msgdispatcher.cpp.o
[ 10%] Building CXX object src/helper/CMakeFiles/corectrl_helper.dir/sysctl/sysfswriter.cpp.o
[ 10%] Building CXX object src/helper/CMakeFiles/corectrl_helper.dir/sysctl/msgreceiver.cpp.o
In file included from /build/source/src/helper/pmon/nlprocexecsocket.cpp:9:
/nix/store/jhi4wsbrxfscrf57k46d1lfq1v8d25kx-glibc-2.38-27-dev/include/linux/cn_proc.h: In function 'proc_cn_event valid_event(proc_cn_event)':
/nix/store/jhi4wsbrxfscrf57k46d1lfq1v8d25kx-glibc-2.38-27-dev/include/linux/cn_proc.h:72:17: error: invalid conversion from 'unsigned int' to 'proc_cn_event' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
   72 |         ev_type &= PROC_EVENT_ALL;
      |                 ^
      |                 |
      |                 unsigned int
/build/source/src/helper/pmon/nlprocexecsocket.cpp: In member function 'ProcessEvent NLProcExecSocket::waitForEvent() const':
/build/source/src/helper/pmon/nlprocexecsocket.cpp:67:24: error: 'PROC_EVENT_EXEC' is not a member of 'proc_event'
   67 |       case proc_event::PROC_EVENT_EXEC:
      |                        ^~~~~~~~~~~~~~~
/build/source/src/helper/pmon/nlprocexecsocket.cpp:71:24: error: 'PROC_EVENT_EXIT' is not a member of 'proc_event'
   71 |       case proc_event::PROC_EVENT_EXIT:
      |                        ^~~~~~~~~~~~~~~
In file included from /build/source/src/helper/pmon/nlprocexecsocket.cpp:11:
/build/source/src/helper/pmon/nlprocexecsocket.cpp: In member function 'int NLProcExecSocket::installSocketFilter() const':
/build/source/src/helper/pmon/nlprocexecsocket.cpp:141:61: error: 'PROC_EVENT_EXEC' is not a member of 'proc_event'
  141 |       BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, htonl(proc_event::PROC_EVENT_EXEC), 0, 6),
      |                                                             ^~~~~~~~~~~~~~~
/build/source/src/helper/pmon/nlprocexecsocket.cpp:159:61: error: 'PROC_EVENT_EXIT' is not a member of 'proc_event'
  159 |       BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, htonl(proc_event::PROC_EVENT_EXIT), 0, 6),
      |                                                             ^~~~~~~~~~~~~~~
make[2]: *** [src/helper/CMakeFiles/corectrl_helper.dir/build.make:230: src/helper/CMakeFiles/corectrl_helper.dir/pmon/nlprocexecsocket.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 10%] Built target corectrl_lib_autogen
[ 10%] Building CXX object src/CMakeFiles/corectrl_lib.dir/__/3rdparty/fmt/src/format.cc.o
[ 10%] Building CXX object src/CMakeFiles/corectrl_lib.dir/__/3rdparty/easyloggingpp/easylogging++.cc.o
[ 11%] Building CXX object src/CMakeFiles/corectrl_lib.dir/common/fileutils.cpp.o
[ 11%] Building CXX object src/CMakeFiles/corectrl_lib.dir/__/3rdparty/pugixml/pugixml.cpp.o
[ 11%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/filecache.cpp.o
[ 11%] Building CXX object src/CMakeFiles/corectrl_lib.dir/common/cryptolayer.cpp.o
[ 12%] Building CXX object src/CMakeFiles/corectrl_lib.dir/corectrl_lib_autogen/mocs_compilation.cpp.o
[ 12%] Building CXX object src/CMakeFiles/corectrl_lib.dir/common/stringutils.cpp.o
[ 13%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/profileiconcache.cpp.o
[ 13%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/commandqueue.cpp.o
[ 13%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/sysmodel.cpp.o
[ 14%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/sysexplorer.cpp.o
[ 14%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/sysmodelfactory.cpp.o
[ 14%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/sysmodelsyncer.cpp.o
[ 15%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/session.cpp.o
[ 15%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/profileview.cpp.o
[ 15%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/profilepartview.cpp.o
[ 16%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/profileviewfactory.cpp.o
[ 16%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/profilestorage.cpp.o
[ 16%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/profilexmlparserfactory.cpp.o
[ 17%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/profilepartxmlparserprovider.cpp.o
[ 17%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/profilexmlparser.cpp.o
[ 17%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/profilepartxmlparser.cpp.o
[ 18%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/profilemanager.cpp.o
[ 18%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/profile.cpp.o
[ 19%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/profilepart.cpp.o
[ 19%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/profilepartprovider.cpp.o
[ 19%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/profilefactory.cpp.o
[ 20%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/ccpro/zipdatasource.cpp.o
[ 20%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/ccpro/zipdatasink.cpp.o
[ 20%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/ccpro/ccproparser.cpp.o
[ 21%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/info/cpuinfo.cpp.o
[ 21%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/info/gpuinfo.cpp.o
[ 21%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/info/swinfo.cpp.o
[ 22%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/info/hwiddatasource.cpp.o
[ 22%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/info/hwidtranslator.cpp.o
[ 22%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/commonutils.cpp.o
[ 23%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/cpuutils.cpp.o
[ 23%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/amdutils.cpp.o
[ 23%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/gpu.cpp.o
[ 25%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/gpuprofilepart.cpp.o
[ 25%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/gpuxmlparser.cpp.o
[ 25%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/cpu.cpp.o
[ 26%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/cpuprofilepart.cpp.o
[ 26%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/cpuxmlparser.cpp.o
[ 26%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/control.cpp.o
[ 27%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/controlmode.cpp.o
[ 27%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/controlmodeprofilepart.cpp.o
[ 27%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/controlmodexmlparser.cpp.o
[ 28%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/controlgroup.cpp.o
[ 28%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/controlgroupprofilepart.cpp.o
[ 28%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/controlgroupxmlparser.cpp.o
[ 29%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/info/infoproviderregistry.cpp.o
[ 29%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/info/common/cpuinfolscpu.cpp.o
[ 29%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/info/common/cpuinfoproccpuinfo.cpp.o
[ 30%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/info/common/gpuinfouevent.cpp.o
[ 30%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/info/common/gpuinforevision.cpp.o
[ 31%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/info/common/gpuinfoopengl.cpp.o
[ 31%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/info/common/gpuinfovulkan.cpp.o
[ 31%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/info/common/swinfokernel.cpp.o
[ 32%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/info/common/swinfomesa.cpp.o
[ 32%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/info/amd/gpuinfopm.cpp.o
[ 32%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/info/amd/gpuinfopmoverdrive.cpp.o
[ 33%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/info/amd/gpuinfovbios.cpp.o
[ 33%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/info/amd/gpuinfovram.cpp.o
[ 33%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/info/amd/gpuinfouniqueid.cpp.o
[ 34%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/noop.cpp.o
[ 34%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/noopprofilepart.cpp.o
[ 34%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/noopxmlparser.cpp.o
[ 35%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/gpucontrolprovider.cpp.o
[ 35%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/handlers/ppdpmhandler.cpp.o
[ 35%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/pmperfmodeprovider.cpp.o
[ 36%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/pmperfmodeprofilepart.cpp.o
[ 36%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/pmperfmodexmlparser.cpp.o
[ 36%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/auto/pmauto.cpp.o
[ 37%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/auto/pmautolegacy.cpp.o
[ 37%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/auto/pmautor600.cpp.o
[ 37%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/auto/pmautoprovider.cpp.o
[ 38%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/auto/pmautoprofilepart.cpp.o
[ 38%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/auto/pmautoxmlparser.cpp.o
[ 38%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/fixed/pmfixed.cpp.o
[ 38%] Linking CXX executable corectrl_helperkiller
[ 39%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/fixed/pmfixedlegacy.cpp.o
[ 39%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/fixed/pmfixedr600.cpp.o
[ 39%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/fixed/pmfixedprovider.cpp.o
[ 40%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/fixed/pmfixedprofilepart.cpp.o
[ 40%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/fixed/pmfixedxmlparser.cpp.o
[ 40%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/pmadvancedprovider.cpp.o
[ 40%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/pmadvancedxmlparser.cpp.o
[ 41%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/pmadvancedprofilepart.cpp.o
make[1]: *** [CMakeFiles/Makefile2:280: src/helper/CMakeFiles/corectrl_helper.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 42%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/dynamicfreq/pmdynamicfreq.cpp.o
[ 42%] Built target corectrl_helperkiller
[ 42%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/dynamicfreq/pmdynamicfreqprovider.cpp.o
[ 42%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/dynamicfreq/pmdynamicfreqprofilepart.cpp.o
[ 43%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/dynamicfreq/pmdynamicfreqxmlparser.cpp.o
[ 43%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/fixedfreq/pmfixedfreq.cpp.o
[ 43%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/fixedfreq/pmfixedfreqprovider.cpp.o
[ 44%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/fixedfreq/pmfixedfreqadvprovider.cpp.o
[ 44%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/fixedfreq/pmfixedfreqprofilepart.cpp.o
[ 44%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/fixedfreq/pmfixedfreqxmlparser.cpp.o
[ 45%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/freqmode/pmfreqmodeprovider.cpp.o
[ 45%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/freqmode/pmfreqmodeprofilepart.cpp.o
[ 45%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/freqmode/pmfreqmodexmlparser.cpp.o
[ 46%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overclock/pmoverclockprovider.cpp.o
[ 46%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overclock/pmoverclockprofilepart.cpp.o
[ 46%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overclock/pmoverclockxmlparser.cpp.o
[ 47%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overclock/freqod/pmfreqod.cpp.o
[ 47%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overclock/freqod/pmfreqodprovider.cpp.o
[ 48%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overclock/freqod/pmfreqodxmlparser.cpp.o
[ 48%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overclock/freqod/pmfreqodprofilepart.cpp.o
[ 48%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/pmoverdrive.cpp.o
[ 48%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/pmoverdriveprovider.cpp.o
[ 48%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/pmoverdrivexmlparser.cpp.o
[ 50%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/pmoverdriveprofilepart.cpp.o
[ 50%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/freqvolt/pmfreqvolt.cpp.o
[ 50%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/freqvolt/pmfreqvoltprofilepart.cpp.o
[ 51%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/freqvolt/pmfreqvoltprovider.cpp.o
[ 51%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/freqvolt/pmfreqvoltxmlparser.cpp.o
[ 52%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/freqrange/pmfreqrange.cpp.o
[ 52%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/freqrange/pmfreqrangeprovider.cpp.o
[ 52%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/freqrange/pmfreqrangeprofilepart.cpp.o
[ 53%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/freqrange/pmfreqrangexmlparser.cpp.o
[ 53%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/voltcurve/pmvoltcurve.cpp.o
[ 54%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/voltcurve/pmvoltcurveprovider.cpp.o
[ 54%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/voltcurve/pmvoltcurveprofilepart.cpp.o
[ 54%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/voltcurve/pmvoltcurvexmlparser.cpp.o
[ 55%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/voltoffset/pmvoltoffset.cpp.o
[ 55%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/voltoffset/pmvoltoffsetprovider.cpp.o
[ 55%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/voltoffset/pmvoltoffsetprofilepart.cpp.o
[ 56%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/voltoffset/pmvoltoffsetxmlparser.cpp.o
[ 56%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/powerprofile/pmpowerprofile.cpp.o
[ 56%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/powerprofile/pmpowerprofileprovider.cpp.o
[ 57%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/powerprofile/pmpowerprofileprofilepart.cpp.o
[ 57%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/powerprofile/pmpowerprofilexmlparser.cpp.o
[ 57%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/powercap/pmpowercap.cpp.o
[ 58%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/powercap/pmpowercapprovider.cpp.o
[ 58%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/powercap/pmpowercapprofilepart.cpp.o
[ 58%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/powercap/pmpowercapxmlparser.cpp.o
[ 59%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/powerstate/pmpowerstate.cpp.o
[ 59%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/powerstate/pmpowerstateprovider.cpp.o
[ 59%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/powerstate/pmpowerstateprofilepart.cpp.o
[ 59%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/powerstate/pmpowerstatemodeprovider.cpp.o
[ 60%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/powerstate/pmpowerstatexmlparser.cpp.o
[ 60%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/powerstate/pmpowerstatemodeprofilepart.cpp.o
[ 61%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/powerstate/pmpowerstatemodexmlparser.cpp.o
[ 61%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/fanmodeprovider.cpp.o
[ 61%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/fanmodeprofilepart.cpp.o
[ 62%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/fanmodexmlparser.cpp.o
[ 62%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/auto/fanauto.cpp.o
[ 62%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/auto/fanautoprovider.cpp.o
[ 63%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/auto/fanautoprofilepart.cpp.o
[ 63%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/auto/fanautoxmlparser.cpp.o
[ 63%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/fixed/fanfixed.cpp.o
[ 64%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/fixed/fanfixedprovider.cpp.o
[ 64%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/fixed/fanfixedprofilepart.cpp.o
[ 65%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/fixed/fanfixedxmlparser.cpp.o
[ 65%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/curve/fancurve.cpp.o
[ 66%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/curve/fancurveprofilepart.cpp.o
[ 66%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/curve/fancurveprovider.cpp.o
[ 66%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/curve/fancurvexmlparser.cpp.o
[ 66%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/cpucontrolprovider.cpp.o
[ 67%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/cpu/cpufreq.cpp.o
[ 67%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/cpu/cpufreqprovider.cpp.o
[ 67%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/cpu/cpufreqprofilepart.cpp.o
[ 68%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/cpu/cpufreqxmlparser.cpp.o
[ 68%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/cpu/cpufreqmodeprovider.cpp.o
[ 68%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/cpu/cpufreqmodeprofilepart.cpp.o
[ 69%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/cpu/cpufreqmodexmlparser.cpp.o
[ 69%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/graphitemprofilepart.cpp.o
[ 69%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/graphitemxmlparser.cpp.o
[ 70%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/gpusensorprovider.cpp.o
[ 70%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/gpufreq.cpp.o
[ 70%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/memfreq.cpp.o
[ 71%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/gputemp.cpp.o
[ 71%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/junctiontemp.cpp.o
[ 72%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/gpuvolt.cpp.o
[ 72%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/memorytemp.cpp.o
[ 72%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/power.cpp.o
[ 72%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/activity.cpp.o
[ 73%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/memusage.cpp.o
[ 73%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/fanspeedrpm.cpp.o
[ 73%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/fanspeedperc.cpp.o
[ 75%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/cpusensorprovider.cpp.o
[ 75%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/cpu/cpufreqpack.cpp.o
[ 75%] Building CXX object src/CMakeFiles/corectrl_lib.dir/app/app.cpp.o
[ 76%] Building CXX object src/CMakeFiles/corectrl_lib.dir/app/appfactory.cpp.o
[ 76%] Building CXX object src/CMakeFiles/corectrl_lib.dir/app/settings.cpp.o
[ 77%] Building CXX object src/CMakeFiles/corectrl_lib.dir/app/singleinstance.cpp.o
[ 77%] Building CXX object src/CMakeFiles/corectrl_lib.dir/app/systray.cpp.o
[ 77%] Building CXX object src/CMakeFiles/corectrl_lib.dir/helper/helpercontrol.cpp.o
[ 78%] Building CXX object src/CMakeFiles/corectrl_lib.dir/helper/helpermonitor.cpp.o
[ 78%] Building CXX object src/CMakeFiles/corectrl_lib.dir/helper/helpersysctl.cpp.o
[ 78%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/uifactory.cpp.o
[ 79%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/qmlitem.cpp.o
[ 79%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/profilemanagerui.cpp.o
[ 79%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/systeminfoui.cpp.o
[ 80%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/qmlcomponentfactory.cpp.o
[ 80%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/qmlcomponentregistry.cpp.o
[ 80%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/sysmodelqmlitem.cpp.o
[ 81%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/gpuqmlitem.cpp.o
[ 81%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/cpuqmlitem.cpp.o
[ 81%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/graphitem.cpp.o
[ 82%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/gpufreqgraphitem.cpp.o
[ 82%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/memfreqgraphitem.cpp.o
[ 82%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/gputempgraphitem.cpp.o
[ 83%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/junctiontempgraphitem.cpp.o
[ 83%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/memorytempgraphitem.cpp.o
[ 83%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/gpuvoltgraphitem.cpp.o
[ 84%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/powergraphitem.cpp.o
[ 84%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/activitygraphitem.cpp.o
[ 84%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/memusagegraphitem.cpp.o
[ 85%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/fanspeedrpmgraphitem.cpp.o
[ 85%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/amd/fanspeedpercgraphitem.cpp.o
[ 85%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/sensors/cpu/cpufreqpackgraphitem.cpp.o
[ 86%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/controlmodeqmlitem.cpp.o
[ 86%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/controlgroupqmlitem.cpp.o
[ 86%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/noopqmlitem.cpp.o
[ 87%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/pmperfmodeqmlitem.cpp.o
[ 87%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/auto/pmautoqmlitem.cpp.o
[ 88%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/fixed/pmfixedqmlitem.cpp.o
[ 88%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/pmadvancedqmlitem.cpp.o
[ 88%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/dynamicfreq/pmdynamicfreqqmlitem.cpp.o
[ 89%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/fixedfreq/pmfixedfreqqmlitem.cpp.o
[ 89%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/freqmode/pmfreqmodeqmlitem.cpp.o
[ 89%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overclock/pmoverclockqmlitem.cpp.o
[ 90%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overclock/freqod/pmfreqodqmlitem.cpp.o
[ 90%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/pmoverdriveqmlitem.cpp.o
[ 90%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/freqvolt/pmfreqvoltqmlitem.cpp.o
[ 91%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/freqrange/pmfreqrangeqmlitem.cpp.o
[ 91%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/voltcurve/pmvoltcurveqmlitem.cpp.o
[ 91%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/overdrive/voltoffset/pmvoltoffsetqmlitem.cpp.o
[ 92%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/powerprofile/pmpowerprofileqmlitem.cpp.o
[ 92%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/advanced/powercap/pmpowercapqmlitem.cpp.o
[ 92%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/powerstate/pmpowerstateqmlitem.cpp.o
[ 93%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/powerstate/pmpowerstatemodeqmlitem.cpp.o
[ 93%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/fanmodeqmlitem.cpp.o
[ 93%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/auto/fanautoqmlitem.cpp.o
[ 94%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/fixed/fanfixedqmlitem.cpp.o
[ 94%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/curve/fancurveqmlitem.cpp.o
[ 94%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/cpu/cpufreqqmlitem.cpp.o
[ 95%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/cpu/cpufreqmodeqmlitem.cpp.o
[ 95%] Linking CXX shared library libcorectrl.so
[ 95%] Built target corectrl_lib
make: *** [Makefile:136: all] Error 2
error: boost::bad_format_string: format-string is ill-formed

[j@lear:~]$ 
```
### Notify maintainers

According to [https://search.nixos.org](https://search.nixos.org/packages?channel=23.11&show=corectrl&from=0&size=50&sort=relevance&type=packages&query=corectrl) the package has no maintainers, but I'm unsure if that information is up to date.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
[j@lear:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.67, NixOS, 24.05 (Uakari), 24.05pre558881.a9bf124c46ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(j): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

[j@lear:~]$
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274374
