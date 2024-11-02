From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kdePackages.qtstyleplugin-kvantum
Date: Sat, 02 Nov 2024 12:05:51 +0000
Message-ID: <353101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353101
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *kdePackages.qtstyleplugin-kvantum*

### Build log
```
Running phase: qmakePrePhase
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/v4c1w2g5vn3m7krbvg0dhhhsjvyjc1b7-source
source root is source/Kvantum
Running phase: patchPhase
applying patch /nix/store/g54c8563dcq2n8qdj15yrjarjcvd2p9y-01989083f9ee75a013c2654e760efd0a1dea4a68.patch
patching file kvantummanager/KvCommand.cpp
patching file kvantummanager/KvantumManager.cpp
Hunk #1 succeeded at 457 (offset -43 lines).
Hunk #2 succeeded at 1979 (offset -5 lines).
Hunk #3 succeeded at 2019 (offset -5 lines).
patching file style/Kvantum.cpp
Hunk #1 succeeded at 612 (offset -30 lines).
Hunk #2 succeeded at 691 (offset -30 lines).
Hunk #3 succeeded at 735 (offset -30 lines).
Hunk #4 succeeded at 776 (offset -30 lines).
Hunk #5 succeeded at 818 (offset -30 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAK>
-- The C compiler identification is GNU 13.3.0
-- The CXX compiler identification is GNU 13.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/hgw57m0jh2w10jsv8x86ng267pm5sla8-gcc-wrapper-13.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/hgw57m0jh2w10jsv8x86ng267pm5sla8-gcc-wrapper-13.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found OpenGL: /nix/store/hinb0m8if8ic0dgm4h6dr2x3yk1f0qcr-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found XKB: /nix/store/plc649w1wgw59ag1x20j5xacf32li398-libxkbcommon-1.7.0/lib/libxkbcommon.so (Required is at least version "0.5.0")
-- Found WrapVulkanHeaders: /nix/store/l8khs1jbgr61fc58798199vikgcmac2w-vulkan-headers-1.3.296.0/include
CMake Error at style/CMakeLists.txt:11 (find_package):
  By not providing "FindKF6WindowSystem.cmake" in CMAKE_MODULE_PATH this
  project has asked CMake to find a package configuration file provided by
  "KF6WindowSystem", but CMake did not find one.

  Could not find a package configuration file provided by "KF6WindowSystem"
  (requested version 6.0.0) with any of the following names:

    KF6WindowSystemConfig.cmake
    kf6windowsystem-config.cmake

  Add the installation prefix of "KF6WindowSystem" to CMAKE_PREFIX_PATH or
  set "KF6WindowSystem_DIR" to a directory containing one of the above files.
  If "KF6WindowSystem" provides a separate development package or SDK, be
  sure it has been installed.


-- Configuring incomplete, errors occurred!
```
### Additional Context

Nixpkgs revision: ab464abbeb3a2833288c6e907488c49c2e599f88

### Notify maintainers

@romildo
@Scrumplex

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11.20241031.20499cc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/fwzviv076mcim4lcll8alk246wk2acws-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353101
