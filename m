From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: obs-studio-plugins.obs-ndi
Date: Wed, 04 Dec 2024 19:22:21 +0000
Message-ID: <361851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361851
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *obs-studio-plugins.obs-ndi*

## Build log

Build Log
```bash
:: nix-shell -p obs-studio-plugins.obs-ndi
this derivation will be built:
  /nix/store/l787ynkd3p10rs4gji9pkwxa8dhn9x8b-obs-ndi-4.14.1.drv
building '/nix/store/l787ynkd3p10rs4gji9pkwxa8dhn9x8b-obs-ndi-4.14.1.drv'...
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/5nwl9lb937f4fc0va65az5lgpsnqjk3d-source
source root is source
Running phase: patchPhase
applying patch /nix/store/4vskdbvdhmqj1mxmrnhb2mr706sqi1h0-hardcode-ndi-path.patch
patching file src/plugin-main.cpp
Hunk #1 succeeded at 304 (offset 60 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/b5ffkqfw46nx4rqmkadhlbgw9f3k8vzx-obs-ndi-4.14.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/b5ffkqfw46nx4rqmkadhlbgw9f3k8vzx-obs-ndi-4.14.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/b5ffkqfw46nx4rqmkadhlbgw9f3k8vzx-obs-ndi-4.14.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/b5ffkqfw46nx4rqmkadhlbgw9f3k8vzx-obs-ndi-4.14.1/share/doc/obs-ndi -DCMAKE_INSTALL_INFODIR=/nix/store/b5ffkqfw46nx4rqmkadhlbgw9f3k8vzx-obs-ndi-4.14.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/b5ffkqfw46nx4rqmkadhlbgw9f3k8vzx-obs-ndi-4.14.1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/b5ffkqfw46nx4rqmkadhlbgw9f3k8vzx-obs-ndi-4.14.1/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/b5ffkqfw46nx4rqmkadhlbgw9f3k8vzx-obs-ndi-4.14.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/b5ffkqfw46nx4rqmkadhlbgw9f3k8vzx-obs-ndi-4.14.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/b5ffkqfw46nx4rqmkadhlbgw9f3k8vzx-obs-ndi-4.14.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/b5ffkqfw46nx4rqmkadhlbgw9f3k8vzx-obs-ndi-4.14.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0/bin/ranlib -DCMAKE_AR=/nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/b5ffkqfw46nx4rqmkadhlbgw9f3k8vzx-obs-ndi-4.14.1 -DENABLE_QT=ON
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
-- Found Threads: TRUE
-- Found CURL: /nix/store/lz8snrzdzwkcbdjccqxd2r4f792cnwsg-curl-8.11.0/lib/libcurl.so (found version "8.11.0")
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found OpenGL: /nix/store/ymhcg6x5jrw3hx8ik1cji6awiybgp9f7-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found XKB: /nix/store/i0d0ws5xwix1dvmwp8w1fr4kz61k11x4-libxkbcommon-1.7.0/lib/libxkbcommon.so (Required is at least version "0.5.0")
-- Found WrapVulkanHeaders: /nix/store/1580k6qby7r99aywz4yad0in1yr33c9i-vulkan-headers-1.3.296.0/include
-- Configuring done (1.2s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j16 SHELL=/nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37/bin/bash
[  5%] Building C object CMakeFiles/plugin-support.dir/plugin-support.c.o
[ 11%] Linking C static library libplugin-support.a
[ 11%] Built target plugin-support
[ 11%] Built target obs-ndi_autogen_timestamp_deps
[ 17%] Automatic MOC and UIC for target obs-ndi
[ 17%] Built target obs-ndi_autogen
[ 35%] Building CXX object CMakeFiles/obs-ndi.dir/src/forms/output-settings.cpp.o
[ 35%] Building CXX object CMakeFiles/obs-ndi.dir/src/forms/obsndi-update.cpp.o
[ 35%] Building CXX object CMakeFiles/obs-ndi.dir/src/obs-support/remote-text.cpp.o
[ 47%] Building CXX object CMakeFiles/obs-ndi.dir/obs-ndi_autogen/mocs_compilation.cpp.o
[ 47%] Building CXX object CMakeFiles/obs-ndi.dir/src/Config.cpp.o
[ 52%] Building CXX object CMakeFiles/obs-ndi.dir/src/obs-support/shared-update.cpp.o
[ 58%] Building CXX object CMakeFiles/obs-ndi.dir/src/main-output.cpp.o
[ 64%] Building CXX object CMakeFiles/obs-ndi.dir/src/obs-ndi-filter.cpp.o
[ 70%] Building CXX object CMakeFiles/obs-ndi.dir/src/obs-ndi-output.cpp.o
[ 76%] Building CXX object CMakeFiles/obs-ndi.dir/src/obs-ndi-source.cpp.o
[ 82%] Building CXX object CMakeFiles/obs-ndi.dir/src/plugin-main.cpp.o
[ 88%] Building CXX object CMakeFiles/obs-ndi.dir/src/preview-output.cpp.o
[ 94%] Building CXX object CMakeFiles/obs-ndi.dir/src/premultiplied-alpha-filter.cpp.o
/build/source/src/forms/obsndi-update.cpp: In constructor 'ObsNdiUpdate::ObsNdiUpdate(const PluginUpdateInfo&, QWidget*)':
/build/source/src/forms/obsndi-update.cpp:177:40: error: 'void QDateTime::setTimeSpec(Qt::TimeSpec)' is deprecated: Use setTimeZone() instead [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
  177 |                 utcDateTime.setTimeSpec(Qt::UTC);
      |                 ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~
In file included from /nix/store/w9g781rqrc12870vji13hycwh47lwsgd-qtbase-6.8.0/include/QtCore/qcborvalue.h:10,
                 from /nix/store/w9g781rqrc12870vji13hycwh47lwsgd-qtbase-6.8.0/include/QtCore/qjsonvalue.h:7,
                 from /nix/store/w9g781rqrc12870vji13hycwh47lwsgd-qtbase-6.8.0/include/QtCore/qjsondocument.h:8,
                 from /nix/store/w9g781rqrc12870vji13hycwh47lwsgd-qtbase-6.8.0/include/QtCore/QJsonDocument:1,
                 from /build/source/src/forms/obsndi-update.h:20,
                 from /build/source/src/forms/obsndi-update.cpp:32:
/nix/store/w9g781rqrc12870vji13hycwh47lwsgd-qtbase-6.8.0/include/QtCore/qdatetime.h:404:10: note: declared here
  404 |     void setTimeSpec(Qt::TimeSpec spec);
      |          ^~~~~~~~~~~
/build/source/src/forms/obsndi-update.cpp:193:37: error: 'void QCheckBox::stateChanged(int)' is deprecated: Use checkStateChanged() instead [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
  193 |                         &QCheckBox::stateChanged, this, [](int state) {
      |                                     ^~~~~~~~~~~~
In file included from /nix/store/w9g781rqrc12870vji13hycwh47lwsgd-qtbase-6.8.0/include/QtWidgets/QCheckBox:1,
                 from /build/source/build/obs-ndi_autogen/include/ui_obsndi-update.h:14,
                 from /build/source/src/forms/obsndi-update.h:24:
/nix/store/w9g781rqrc12870vji13hycwh47lwsgd-qtbase-6.8.0/include/QtWidgets/qcheckbox.h:41:10: note: declared here
   41 |     void stateChanged(int);
      |          ^~~~~~~~~~~~
cc1plus: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-ndi.dir/build.make:90: CMakeFiles/obs-ndi.dir/src/forms/obsndi-update.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:115: CMakeFiles/obs-ndi.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
error: builder for '/nix/store/l787ynkd3p10rs4gji9pkwxa8dhn9x8b-obs-ndi-4.14.1.drv' failed with exit code 2;
       last 25 log lines:
       > /build/source/src/forms/obsndi-update.cpp:177:40: error: 'void QDateTime::setTimeSpec(Qt::TimeSpec)' is deprecated: Use setTimeZone() instead [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
       >   177 |                 utcDateTime.setTimeSpec(Qt::UTC);
       >       |                 ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~
       > In file included from /nix/store/w9g781rqrc12870vji13hycwh47lwsgd-qtbase-6.8.0/include/QtCore/qcborvalue.h:10,
       >                  from /nix/store/w9g781rqrc12870vji13hycwh47lwsgd-qtbase-6.8.0/include/QtCore/qjsonvalue.h:7,
       >                  from /nix/store/w9g781rqrc12870vji13hycwh47lwsgd-qtbase-6.8.0/include/QtCore/qjsondocument.h:8,
       >                  from /nix/store/w9g781rqrc12870vji13hycwh47lwsgd-qtbase-6.8.0/include/QtCore/QJsonDocument:1,
       >                  from /build/source/src/forms/obsndi-update.h:20,
       >                  from /build/source/src/forms/obsndi-update.cpp:32:
       > /nix/store/w9g781rqrc12870vji13hycwh47lwsgd-qtbase-6.8.0/include/QtCore/qdatetime.h:404:10: note: declared here
       >   404 |     void setTimeSpec(Qt::TimeSpec spec);
       >       |          ^~~~~~~~~~~
       > /build/source/src/forms/obsndi-update.cpp:193:37: error: 'void QCheckBox::stateChanged(int)' is deprecated: Use checkStateChanged() instead [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
       >   193 |                         &QCheckBox::stateChanged, this, [](int state) {
       >       |                                     ^~~~~~~~~~~~
       > In file included from /nix/store/w9g781rqrc12870vji13hycwh47lwsgd-qtbase-6.8.0/include/QtWidgets/QCheckBox:1,
       >                  from /build/source/build/obs-ndi_autogen/include/ui_obsndi-update.h:14,
       >                  from /build/source/src/forms/obsndi-update.h:24:
       > /nix/store/w9g781rqrc12870vji13hycwh47lwsgd-qtbase-6.8.0/include/QtWidgets/qcheckbox.h:41:10: note: declared here
       >    41 |     void stateChanged(int);
       >       |          ^~~~~~~~~~~~
       > cc1plus: all warnings being treated as errors
       > make[2]: *** [CMakeFiles/obs-ndi.dir/build.make:90: CMakeFiles/obs-ndi.dir/src/forms/obsndi-update.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:115: CMakeFiles/obs-ndi.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/l787ynkd3p10rs4gji9pkwxa8dhn9x8b-obs-ndi-4.14.1.drv'.
```
## Additional context

## Metadata

`:: nix-shell -p nix-info --run "nix-info -m"`:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.10-xanmod1, NixOS, 25.05 (Warbler), 25.05beta713604.fa42b5a5f401`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"home-manager, nixos, nur"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@jshcmpbll

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361851
