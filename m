From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pipecontrol
Date: Wed, 12 Mar 2025 10:57:56 +0000
Message-ID: <389189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389189
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Build pipecontrol on the default branch

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/291902578

### Relevant log output

```console
copying path '/nix/store/l3j359kmq7my1ivany6g51nr22x0rrl3-source' from 'https://cache.nixos.org'...
copying path '/nix/store/a5j57j69kfi6g9kpk65421lkc70944zh-extra-cmake-modules-5.116.0' from 'https://cache.nixos.org'...
copying path '/nix/store/05b027h7fwcfwz8f3srcyk5m4rm6axhq-kcoreaddons-5.116.0' from 'https://cache.nixos.org'...
copying path '/nix/store/34ngnlk0zv878kvw382v2f7c6w175y29-kcoreaddons-5.116.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/dj0mip9xvplak5r95pz320y6a5xmjydf-ki18n-5.116.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4v15qilvnx2ifyy218j28xq6zg281ksv-qtgraphicaleffects-5.15.16' from 'https://cache.nixos.org'...
copying path '/nix/store/nsnyds1c4mcsw81xyb5qx4p9cgiih41y-qtquickcontrols2-5.15.16' from 'https://cache.nixos.org'...
copying path '/nix/store/iw12aj38s7a6fy5z113mdc6zal0x4b6k-xcb-util-0.4.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/80sbp04kffaid5j8c72j2dwrqjibzr02-xcb-util-image-0.4.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3jw33k6kfgj6nfqwpx9h3abha6kh26vf-xcb-util-renderutil-0.3.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1f4dl5prrywyf1xn2r1iiacnpj2gdsdk-xcb-util-wm-0.4.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r79imwsrjaqwfp1zqkdjkbzdw3g1yfsk-xcb-util-keysyms-0.4.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bvlh88n1xjjjymyv4fc9xwizl3685pqs-qtbase-5.15.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ayqcj1wg40kbqyh1zdgnpy337nc9llav-kirigami2-5.116.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hd2w8prh3yd59524dhw59jqr8k21giqz-qtquickcontrols2-5.15.16-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/s3ly7yx8pg18n9nb9i09v95r0vg7v441-ki18n-5.116.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/26y5wzvfnhy6yxa1290l937dl7y9vbsq-ki18n-5.116.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qkq4cjnzzj82xfb9xl715mqn2ffi4lzc-kirigami2-5.116.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/74a3q96d2wc3qygpa1fa88fqmwkysfnb-kcoreaddons-5.116.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vap3v2545zkfk6w21qr6qijdyxg4dg4v-qtsvg-5.15.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zksyz9gr46myvi5libvjdv8b518fjwym-qtdeclarative-5.15.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3wl1vk7pj3zgkzy2injislz06sd6wl50-qtquickcontrols-5.15.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0y19hzil9bqsvm2krgn37fwap1gmmqar-qtquickcontrols2-5.15.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/q87l0h0119xi2ixlvk0nvdnxd6l2zglh-qttools-5.15.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/218h2zj0qk5lgby2hsaz0250vf3w29qa-qtwayland-5.15.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8bainq18m15ppbc3v2k0f865gq6ikdip-wrap-qt5-apps-hook' from 'https://cache.nixos.org'...
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/l3j359kmq7my1ivany6g51nr22x0rrl3-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/doc/pipecontrol -DCMAKE_INSTALL_INFODIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/include -DCMAKE_INSTALL_SBINDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/gj9lra51hwhxnhz05jqk5lh03wipamv0-gcc-wrapper-14-20241116/bin/strip -DCMAKE_RANLIB=/nix/store/gj9lra51hwhxnhz05jqk5lh03wipamv0-gcc-wrapper-14-20241116/bin/ranlib -DCMAKE_AR=/nix/store/gj9lra51hwhxnhz05jqk5lh03wipamv0-gcc-wrapper-14-20241116/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11 -DKDE_INSTALL_EXECROOTDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11 -DKDE_INSTALL_BINDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/bin -DKDE_INSTALL_SBINDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/sbin -DKDE_INSTALL_LIBDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/lib/cmake -DKDE_INSTALL_INCLUDEDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_DATAROOTDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share -DKDE_INSTALL_DATADIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/kconf_update -DKDE_INSTALL_KSERVICES5DIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/kservices5 -DKDE_INSTALL_KSERVICETYPES5DIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/kservicetypes5 -DKDE_INSTALL_KXMLGUI5DIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/kxmlgui5 -DKDE_INSTALL_KNOTIFY5RCDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/knotifications5 -DKDE_INSTALL_ICONDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/appdata -DKDE_INSTALL_MANDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/man -DKDE_INSTALL_INFODIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/etc -DKDE_INSTALL_CONFDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/etc/xdg/autostart -DKDE_INSTALL_QTPLUGINDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/lib/qt-5.15.16/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/lib/qt-5.15.16/plugins -DKDE_INSTALL_QMLDIR=/nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11/lib/qt-5.15.16/qml -DECM_DIR=/nix/store/a5j57j69kfi6g9kpk65421lkc70944zh-extra-cmake-modules-5.116.0/share/ECM/cmake
-- The C compiler identification is GNU 14.2.1
-- The CXX compiler identification is GNU 14.2.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/gj9lra51hwhxnhz05jqk5lh03wipamv0-gcc-wrapper-14-20241116/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/gj9lra51hwhxnhz05jqk5lh03wipamv0-gcc-wrapper-14-20241116/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
Installing in /nix/store/jf0lq6l5ix2mrypdhac57y2qxq5d0znz-pipecontrol-0.2.11. Run /build/source/build/prefix.sh to set the environment for pipecontrol.
-- Looking for __GLIBC__
-- Looking for __GLIBC__ - found
-- Performing Test _OFFT_IS_64BIT
-- Performing Test _OFFT_IS_64BIT - Success
-- Performing Test HAVE_DATE_TIME
-- Performing Test HAVE_DATE_TIME - Success
-- Found KF5Kirigami2: /nix/store/qkq4cjnzzj82xfb9xl715mqn2ffi4lzc-kirigami2-5.116.0-dev/lib/cmake/KF5Kirigami2/KF5Kirigami2Config.cmake (found version "5.116.0")
-- Found Gettext: /nix/store/4ls7162s9rkw6axz3hdnhxss4v0xjq81-gettext-0.22.5/bin/msgmerge (found version "0.22.5")
-- Found KF5I18n: /nix/store/26y5wzvfnhy6yxa1290l937dl7y9vbsq-ki18n-5.116.0-dev/lib/cmake/KF5I18n/KF5I18nConfig.cmake (found version "5.116.0")
-- Found KF5CoreAddons: /nix/store/74a3q96d2wc3qygpa1fa88fqmwkysfnb-kcoreaddons-5.116.0-dev/lib/cmake/KF5CoreAddons/KF5CoreAddonsConfig.cmake (found version "5.116.0")
-- Found KF5: success (found suitable version "5.116.0", minimum required is "5.68.0") found components: Kirigami2 I18n CoreAddons
-- Found PkgConfig: /nix/store/8cczxvv6hpngc9mxal0wx0lzny4vjp4n-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'libpipewire-0.3'
--   Found libpipewire-0.3, version 1.4.0
-- Configuring done (1.7s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_DOCDIR
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j14 SHELL=/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash
[  0%] Built target pipecontrol_autogen_timestamp_deps
[  4%] Automatic MOC and UIC for target pipecontrol
[  4%] Built target pipecontrol_autogen
[  9%] Automatic RCC for qml.qrc
[ 19%] Building CXX object CMakeFiles/pipecontrol.dir/src/main.cpp.o
[ 19%] Building CXX object CMakeFiles/pipecontrol.dir/pipecontrol_autogen/mocs_compilation.cpp.o
[ 23%] Building CXX object CMakeFiles/pipecontrol.dir/src/pw/qpipewirealsanode.cpp.o
[ 42%] Building CXX object CMakeFiles/pipecontrol.dir/src/pw/qpipewiresettings.cpp.o
[ 42%] Building CXX object CMakeFiles/pipecontrol.dir/src/pw/qpipewire.cpp.o
[ 42%] Building CXX object CMakeFiles/pipecontrol.dir/src/pw/qpipewiremetadata.cpp.o
[ 42%] Building CXX object CMakeFiles/pipecontrol.dir/src/pw/qpipewirenode.cpp.o
[ 52%] Building CXX object CMakeFiles/pipecontrol.dir/src/pw/qpipewiredevice.cpp.o
[ 52%] Building CXX object CMakeFiles/pipecontrol.dir/src/pw/qpipewireclient.cpp.o
[ 57%] Building CXX object CMakeFiles/pipecontrol.dir/src/pw/qpipewirelink.cpp.o
[ 61%] Building CXX object CMakeFiles/pipecontrol.dir/src/pw/qpipewireport.cpp.o
[ 66%] Building CXX object CMakeFiles/pipecontrol.dir/src/pw/qpipewireprofiler.cpp.o
[ 76%] Building CXX object CMakeFiles/pipecontrol.dir/src/pw/qpipewirenodelistmodel.cpp.o
[ 76%] Building CXX object CMakeFiles/pipecontrol.dir/src/pw/media-session/alsaproperties.cpp.o
/build/source/src/pw/qpipewiresettings.cpp: In member function 'void QPipewireSettings::keyUpdated(uint32_t, const char*, const char*, const char*)':
/build/source/src/pw/qpipewiresettings.cpp:39:45: warning: unused parameter 'id' []
   39 | void QPipewireSettings::keyUpdated(uint32_t id, const char *key, const char *type, const char *value)
      |                                    ~~~~~~~~~^~
/build/source/src/pw/qpipewiresettings.cpp:39:78: warning: unused parameter 'type' []
   39 | void QPipewireSettings::keyUpdated(uint32_t id, const char *key, const char *type, const char *value)
      |                                                                  ~~~~~~~~~~~~^~~~
[ 80%] Building CXX object CMakeFiles/pipecontrol.dir/src/pw/utils.cpp.o
/build/source/src/pw/qpipewireclient.cpp:51:1: warning: missing initializer for member 'pw_client_events::permissions' []
   51 | };
      | ^
/build/source/src/pw/qpipewireclient.cpp: In constructor 'QPipewireClient::QPipewireClient(QPipewire*, uint32_t, const spa_dict*)':
/build/source/src/pw/qpipewireclient.cpp:55:82: warning: unused parameter 'props' []
   55 | QPipewireClient::QPipewireClient(QPipewire *parent, uint32_t id, const spa_dict* props)
      |                                                                  ~~~~~~~~~~~~~~~~^~~~~
In file included from /nix/store/14vi69028kgf44qwri85z3c5vzcpmv38-pipewire-1.4.0-dev/include/spa-0.2/spa/utils/hook.h:12,
                 from /build/source/src/pw/qpipewireprofiler.h:19,
                 from /build/source/src/pw/qpipewireprofiler.cpp:17:
/build/source/src/pw/qpipewireprofiler.cpp: In member function 'void QPipewireProfiler::_profiler_profile(const spa_pod*)':
/nix/store/14vi69028kgf44qwri85z3c5vzcpmv38-pipewire-1.4.0-dev/include/spa-0.2/spa/utils/defs.h:429:33: warning: 'void* memset(void*, int, size_t)' clearing an object of non-trivial type 'struct QPipewireProfiler::point'; use assignment or value-initialization instead []
  429 | #define spa_memzero(x,l) (memset((x), 0, (l)))
      |                           ~~~~~~^~~~~~~~~~~~~
/nix/store/14vi69028kgf44qwri85z3c5vzcpmv38-pipewire-1.4.0-dev/include/spa-0.2/spa/utils/defs.h:430:22: note: in expansion of macro 'spa_memzero'
  430 | #define spa_zero(x) (spa_memzero(&(x), sizeof(x)))
      |                      ^~~~~~~~~~~
/build/source/src/pw/qpipewireprofiler.cpp:46:9: note: in expansion of macro 'spa_zero'
   46 |         spa_zero(point);
      |         ^~~~~~~~
/build/source/src/pw/qpipewireprofiler.h:40:12: note: 'struct QPipewireProfiler::point' declared here
   40 |     struct point {
      |            ^~~~~
/build/source/src/pw/qpipewireprofiler.cpp: In member function 'int QPipewireProfiler::process_driver_block(const spa_pod*, point*)':
/nix/store/14vi69028kgf44qwri85z3c5vzcpmv38-pipewire-1.4.0-dev/include/spa-0.2/spa/utils/defs.h:429:33: warning: 'void* memset(void*, int, size_t)' clearing an object of non-trivial type 'struct QPipewireNode::measurement'; use assignment or value-initialization instead []
  429 | #define spa_memzero(x,l) (memset((x), 0, (l)))
      |                           ~~~~~~^~~~~~~~~~~~~
/nix/store/14vi69028kgf44qwri85z3c5vzcpmv38-pipewire-1.4.0-dev/include/spa-0.2/spa/utils/defs.h:430:22: note: in expansion of macro 'spa_memzero'
  430 | #define spa_zero(x) (spa_memzero(&(x), sizeof(x)))
      |                      ^~~~~~~~~~~
/build/source/src/pw/qpipewireprofiler.cpp:112:5: note: in expansion of macro 'spa_zero'
  112 |     spa_zero(measure);
      |     ^~~~~~~~
In file included from /build/source/src/pw/qpipewireprofiler.h:25:
/build/source/src/pw/qpipewirenode.h:110:12: note: 'struct QPipewireNode::measurement' declared here
  110 |     struct measurement {
      |            ^~~~~~~~~~~
/build/source/src/pw/qpipewireprofiler.cpp:128:30: warning: comparison of integer expressions of different signedness: 'int' and 'uint32_t' {aka 'unsigned int'} []
  128 |             if (i && i->id() == id) {
      |                      ~~~~~~~~^~~~~
/build/source/src/pw/qpipewireprofiler.cpp: In member function 'int QPipewireProfiler::process_follower_block(const spa_pod*, point*)':
/nix/store/14vi69028kgf44qwri85z3c5vzcpmv38-pipewire-1.4.0-dev/include/spa-0.2/spa/utils/defs.h:429:33: warning: 'void* memset(void*, int, size_t)' clearing an object of non-trivial type 'struct QPipewireNode::measurement'; use assignment or value-initialization instead []
  429 | #define spa_memzero(x,l) (memset((x), 0, (l)))
      |                           ~~~~~~^~~~~~~~~~~~~
/nix/store/14vi69028kgf44qwri85z3c5vzcpmv38-pipewire-1.4.0-dev/include/spa-0.2/spa/utils/defs.h:430:22: note: in expansion of macro 'spa_memzero'
  430 | #define spa_zero(x) (spa_memzero(&(x), sizeof(x)))
      |                      ^~~~~~~~~~~
/build/source/src/pw/qpipewireprofiler.cpp:160:5: note: in expansion of macro 'spa_zero'
  160 |     spa_zero(measure);
      |     ^~~~~~~~
/build/source/src/pw/qpipewirenode.h:110:12: note: 'struct QPipewireNode::measurement' declared here
  110 |     struct measurement {
      |            ^~~~~~~~~~~
/build/source/src/pw/qpipewireprofiler.cpp:176:30: warning: comparison of integer expressions of different signedness: 'int' and 'uint32_t' {aka 'unsigned int'} []
  176 |             if (i && i->id() == id) {
      |                      ~~~~~~~~^~~~~
/build/source/src/pw/qpipewireprofiler.cpp: In constructor 'QPipewireProfiler::QPipewireProfiler(QPipewire*, uint32_t, const spa_dict*)':
/build/source/src/pw/qpipewireprofiler.cpp:199:86: warning: unused parameter 'props' []
  199 | QPipewireProfiler::QPipewireProfiler(QPipewire *parent, uint32_t id, const spa_dict* props)
      |                                                                      ~~~~~~~~~~~~~~~~^~~~~
/build/source/src/pw/qpipewiremetadata.cpp: In constructor 'QPipewireMetadata::QPipewireMetadata(QPipewire*, uint32_t, const spa_dict*)':
/build/source/src/pw/qpipewiremetadata.cpp:58:86: warning: unused parameter 'props' []
   58 | QPipewireMetadata::QPipewireMetadata(QPipewire *parent, uint32_t id, const spa_dict* props)
      |                                                                      ~~~~~~~~~~~~~~~~^~~~~
/build/source/src/pw/qpipewirenodelistmodel.cpp: In member function 'virtual QVariant QPipewireNodeListModel::headerData(int, Qt::Orientation, int) const':
/build/source/src/pw/qpipewirenodelistmodel.cpp:141:49: warning: unused parameter 'section' []
  141 | QVariant QPipewireNodeListModel::headerData(int section, Qt::Orientation orientation, int role) const
      |                                             ~~~~^~~~~~~
/build/source/src/pw/qpipewirenodelistmodel.cpp:141:74: warning: unused parameter 'orientation' []
  141 | QVariant QPipewireNodeListModel::headerData(int section, Qt::Orientation orientation, int role) const
      |                                                          ~~~~~~~~~~~~~~~~^~~~~~~~~~~
/build/source/src/pw/qpipewireport.cpp: In constructor 'QPipewirePort::QPipewirePort(QPipewire*, uint32_t, const spa_dict*)':
/build/source/src/pw/qpipewireport.cpp:42:78: warning: unused parameter 'props' []
   42 | QPipewirePort::QPipewirePort(QPipewire* parent, uint32_t id, const spa_dict* props)
      |                                                              ~~~~~~~~~~~~~~~~^~~~~
/build/source/src/pw/qpipewireport.cpp: In member function 'void QPipewirePort::_port_info(const pw_port_info*)':
/build/source/src/pw/qpipewireport.cpp:88:59: warning: unused parameter 'info' []
   88 | void QPipewirePort::_port_info(const struct pw_port_info *info)
      |                                ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~
/build/source/src/pw/qpipewireport.cpp: In member function 'void QPipewirePort::_port_param(int, uint32_t, uint32_t, uint32_t, const spa_pod*)':
/build/source/src/pw/qpipewireport.cpp:112:37: warning: unused parameter 'seq' []
  112 | void QPipewirePort::_port_param(int seq, uint32_t id, uint32_t index, uint32_t next, const struct spa_pod *param)
      |                                 ~~~~^~~
/build/source/src/pw/qpipewireport.cpp:112:51: warning: unused parameter 'id' []
  112 | void QPipewirePort::_port_param(int seq, uint32_t id, uint32_t index, uint32_t next, const struct spa_pod *param)
      |                                          ~~~~~~~~~^~
/build/source/src/pw/qpipewireport.cpp:112:64: warning: unused parameter 'index' []
  112 | void QPipewirePort::_port_param(int seq, uint32_t id, uint32_t index, uint32_t next, const struct spa_pod *param)
      |                                                       ~~~~~~~~~^~~~~
/build/source/src/pw/qpipewireport.cpp:112:80: warning: unused parameter 'next' []
  112 | void QPipewirePort::_port_param(int seq, uint32_t id, uint32_t index, uint32_t next, const struct spa_pod *param)
      |                                                                       ~~~~~~~~~^~~~
/build/source/src/pw/qpipewireport.cpp:112:108: warning: unused parameter 'param' []
  112 | void QPipewirePort::_port_param(int seq, uint32_t id, uint32_t index, uint32_t next, const struct spa_pod *param)
      |                                                                                      ~~~~~~~~~~~~~~~~~~~~~~^~~~~
/build/source/src/pw/qpipewire.cpp:138:1: warning: missing initializer for member 'pw_core_events::bound_props' []
  138 | };
      | ^
[ 85%] Building CXX object CMakeFiles/pipecontrol.dir/src/systemdservice.cpp.o
/build/source/src/pw/qpipewiredevice.cpp: In member function 'void QPipewireDevice::_device_param(int, uint32_t, uint32_t, uint32_t, const spa_pod*)':
/build/source/src/pw/qpipewiredevice.cpp:69:14: warning: unused variable 'type' []
   69 |     uint32_t type = SPA_POD_ARRAY_VALUE_TYPE(volumes);
      |              ^~~~
/build/source/src/pw/qpipewiredevice.cpp:50:41: warning: unused parameter 'seq' []
   50 | void QPipewireDevice::_device_param(int seq, uint32_t id, uint32_t index, uint32_t next, const struct spa_pod* param)
      |                                     ~~~~^~~
/build/source/src/pw/qpipewiredevice.cpp:50:55: warning: unused parameter 'id' []
   50 | void QPipewireDevice::_device_param(int seq, uint32_t id, uint32_t index, uint32_t next, const struct spa_pod* param)
      |                                              ~~~~~~~~~^~
/build/source/src/pw/qpipewiredevice.cpp:50:68: warning: unused parameter 'index' []
   50 | void QPipewireDevice::_device_param(int seq, uint32_t id, uint32_t index, uint32_t next, const struct spa_pod* param)
      |                                                           ~~~~~~~~~^~~~~
/build/source/src/pw/qpipewiredevice.cpp:50:84: warning: unused parameter 'next' []
   50 | void QPipewireDevice::_device_param(int seq, uint32_t id, uint32_t index, uint32_t next, const struct spa_pod* param)
      |                                                                           ~~~~~~~~~^~~~
/build/source/src/pw/qpipewiredevice.cpp: In constructor 'QPipewireDevice::QPipewireDevice(QPipewire*, uint32_t, const spa_dict*)':
/build/source/src/pw/qpipewiredevice.cpp:84:82: warning: unused parameter 'props' []
   84 | QPipewireDevice::QPipewireDevice(QPipewire* parent, uint32_t id, const spa_dict* props)
      |                                                                  ~~~~~~~~~~~~~~~~^~~~~
/build/source/src/pw/qpipewirenode.cpp: In member function 'void QPipewireNode::_event_param(int, uint32_t, uint32_t, uint32_t, const spa_pod*)':
/build/source/src/pw/qpipewirenode.cpp:168:18: warning: unused variable 'type' []
  168 |         uint32_t type = SPA_POD_ARRAY_VALUE_TYPE(volumes);
      |                  ^~~~
/build/source/src/pw/qpipewirenode.cpp:157:27: warning: unused variable 'obj' []
  157 |     const spa_pod_object *obj = (const struct spa_pod_object*)param;
      |                           ^~~
/build/source/src/pw/qpipewirenode.cpp:152:38: warning: unused parameter 'seq' []
  152 | void QPipewireNode::_event_param(int seq, uint32_t id, uint32_t index, uint32_t next, const spa_pod* param)
      |                                  ~~~~^~~
/build/source/src/pw/qpipewirenode.cpp:152:52: warning: unused parameter 'id' []
  152 | void QPipewireNode::_event_param(int seq, uint32_t id, uint32_t index, uint32_t next, const spa_pod* param)
      |                                           ~~~~~~~~~^~
/build/source/src/pw/qpipewirenode.cpp:152:65: warning: unused parameter 'index' []
  152 | void QPipewireNode::_event_param(int seq, uint32_t id, uint32_t index, uint32_t next, const spa_pod* param)
      |                                                        ~~~~~~~~~^~~~~
/build/source/src/pw/qpipewirenode.cpp:152:81: warning: unused parameter 'next' []
  152 | void QPipewireNode::_event_param(int seq, uint32_t id, uint32_t index, uint32_t next, const spa_pod* param)
      |                                                                        ~~~~~~~~~^~~~
/build/source/src/pw/qpipewirenode.cpp: In member function 'void QPipewireNode::setProperty(const char*, QVariant)':
/build/source/src/pw/qpipewirenode.cpp:344:45: warning: unused parameter 'key' []
  344 | void QPipewireNode::setProperty(const char *key, QVariant value)
      |                                 ~~~~~~~~~~~~^~~
/build/source/src/pw/qpipewirenode.cpp:344:59: warning: unused parameter 'value' []
  344 | void QPipewireNode::setProperty(const char *key, QVariant value)
      |                                                  ~~~~~~~~~^~~~~
/build/source/src/pw/qpipewirenode.cpp: In member function 'void QPipewireNode::setProperties(spa_pod*)':
/build/source/src/pw/qpipewirenode.cpp:352:33: error: cannot convert 'spa_node*' to 'pw_node*'
  352 |     int res = pw_node_set_param(m_spa_node, SPA_PARAM_Props, 0, properties);
      |                                 ^~~~~~~~~~
      |                                 |
      |                                 spa_node*
In file included from /build/source/src/pw/qpipewirenode.h:26,
                 from /build/source/src/pw/qpipewirenode.cpp:17:
/nix/store/14vi69028kgf44qwri85z3c5vzcpmv38-pipewire-1.4.0-dev/include/pipewire-0.3/pipewire/node.h:218:56: note:   initializing argument 1 of 'int pw_node_set_param(pw_node*, uint32_t, uint32_t, const spa_pod*)'
  218 | PW_API_NODE_IMPL int pw_node_set_param(struct pw_node *object, uint32_t id, uint32_t flags,
      |                                        ~~~~~~~~~~~~~~~~^~~~~~
/build/source/src/pw/qpipewirenode.cpp: In member function 'void QPipewireNode::enumParams()':
/build/source/src/pw/qpipewirenode.cpp:384:25: error: cannot convert 'spa_node*' to 'pw_node*'
  384 |     pw_node_enum_params(m_spa_node, _props_seq++, SPA_PARAM_Props, 0, 0, filter);
      |                         ^~~~~~~~~~
      |                         |
      |                         spa_node*
/nix/store/14vi69028kgf44qwri85z3c5vzcpmv38-pipewire-1.4.0-dev/include/pipewire-0.3/pipewire/node.h:208:58: note:   initializing argument 1 of 'int pw_node_enum_params(pw_node*, int, uint32_t, uint32_t, uint32_t, const spa_pod*)'
  208 | PW_API_NODE_IMPL int pw_node_enum_params(struct pw_node *object,
      |                                          ~~~~~~~~~~~~~~~~^~~~~~
[ 90%] Building CXX object CMakeFiles/pipecontrol.dir/pipecontrol_autogen/EWIEGA46WW/qrc_qml.cpp.o
make[2]: *** [CMakeFiles/pipecontrol.dir/build.make:180: CMakeFiles/pipecontrol.dir/src/pw/qpipewirenode.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
/build/source/src/systemdservice.cpp: In member function 'bool SystemdService::checkIsRunning()':
/build/source/src/systemdservice.cpp:105:18: warning: unused variable 'jobqueued' []
  105 |             uint jobqueued = busArgument.asVariant().toUInt();
      |                  ^~~~~~~~~
/build/source/src/systemdservice.cpp:76:36: warning: unused variable 'elementType' []
   76 |         QDBusArgument::ElementType elementType = busArgument.currentType();
      |                                    ^~~~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:156: CMakeFiles/pipecontrol.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```

### Additional context

_No response_

### System metadata

```console
$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.18, NixOS, 25.05 (Warbler), 25.05.20250311.f32e6d2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/v492h0q0rryc6h1xvs3cchx3kvckzcvl-source`
```

### Notify maintainers

@TilCreator 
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

[^1]

[^1]: Please consider [giving up MS GitHub](https://sfconservancy.org/GiveUpGitHub/) or offering a non-proprietary, non-US-corporate-controlled mirror for this free software project. I wish to delete this Microsoft account in the future, but I need more projects like this to support alternative methods to send patches & contribute.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389189
