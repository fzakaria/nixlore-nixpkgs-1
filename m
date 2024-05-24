From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: fix build with CUDA support
Date: Fri, 24 May 2024 16:32:20 +0000
Message-ID: <314186.c2129954434@nixpkgs.nixlore.dev>
In-Reply-To: <314186@nixpkgs.nixlore.dev>
References: <314186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314186#issuecomment-2129954434
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
opencv> shrinking /nix/store/kbc392n8w8cpls0qh0l7v8gfcji3ay0v-opencv-4.9.0-package_tests/opencv_test_xphoto
opencv> checking for references to /build/ in /nix/store/kbc392n8w8cpls0qh0l7v8gfcji3ay0v-opencv-4.9.0-package_tests...
opencv> patching script interpreter paths in /nix/store/kbc392n8w8cpls0qh0l7v8gfcji3ay0v-opencv-4.9.0-package_tests
opencv> /nix/store/kbc392n8w8cpls0qh0l7v8gfcji3ay0v-opencv-4.9.0-package_tests/samples/install/linux_verify.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26/bin/bash"
nomacs> building '/nix/store/90pgcnhpfk9cgcpgfq7nfviy2rzsngp0-nomacs-3.17.2295.drv'
nomacs> Running phase: qtPreHook
nomacs> Running phase: unpackPhase
nomacs> unpacking source archive /nix/store/cvahscwvbn4q0an1mar9y3w95ai9iqh8-source
nomacs> source root is source/ImageLounge
nomacs> Running phase: patchPhase
nomacs> Running phase: updateAutotoolsGnuConfigScriptsPhase
nomacs> Running phase: configurePhase
nomacs> fixing cmake files...
nomacs> cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/nsvyc4vg8wlw9j093ikmys3gr4jsl11j-nomacs-3.17.2295/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/nsvyc4vg8wlw9j093ikmys3gr4jsl11j-nomacs-3.17.2295/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/nsvyc4vg8wlw9j093ikmys3gr4jsl11j-nomacs-3.17.2295/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/nsvyc4vg8wlw9j093ikmys3gr4jsl11j-nomacs-3.17.2295/share/doc/nomacs -DCMAKE_INSTALL_INFODIR=/nix/store/nsvyc4vg8wlw9j093ikmys3gr4jsl11j-nomacs-3.17.2295/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/w1yhmx36vy6l2vz7y7w03iaaplwffd0n-nomacs-3.17.2295-man/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/nsvyc4vg8wlw9j093ikmys3gr4jsl11j-nomacs-3.17.2295/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/nsvyc4vg8wlw9j093ikmys3gr4jsl11j-nomacs-3.17.2295/include -DCMAKE_INSTALL_SBINDIR=/nix/store/nsvyc4vg8wlw9j093ikmys3gr4jsl11j-nomacs-3.17.2295/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/nsvyc4vg8wlw9j093ikmys3gr4jsl11j-nomacs-3.17.2295/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/nsvyc4vg8wlw9j093ikmys3gr4jsl11j-nomacs-3.17.2295/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0/bin/ranlib -DCMAKE_AR=/nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/nsvyc4vg8wlw9j093ikmys3gr4jsl11j-nomacs-3.17.2295 -DENABLE_OPENCV:BOOL=TRUE -DENABLE_QUAZIP:BOOL=TRUE -DENABLE_RAW:BOOL=TRUE -DENABLE_TIFF:BOOL=TRUE -DENABLE_TRANSLATIONS:BOOL=TRUE -DUSE_SYSTEM_QUAZIP:BOOL=TRUE 
nomacs> CMake Deprecation Warning at CMakeLists.txt:3 (cmake_minimum_required):
nomacs>   Compatibility with CMake < 3.5 will be removed from a future version of
nomacs>   CMake.
nomacs> 
nomacs>   Update the VERSION argument <min> value or use a ...<max> suffix to tell
nomacs>   CMake that the project does not need compatibility with older versions.
nomacs> 
nomacs> 
nomacs> -- The C compiler identification is GNU 13.2.0
nomacs> -- The CXX compiler identification is GNU 13.2.0
nomacs> -- Detecting C compiler ABI info
nomacs> -- Detecting C compiler ABI info - done
nomacs> -- Check for working C compiler: /nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0/bin/gcc - skipped
nomacs> -- Detecting C compile features
nomacs> -- Detecting C compile features - done
nomacs> -- Detecting CXX compiler ABI info
nomacs> -- Detecting CXX compiler ABI info - done
nomacs> -- Check for working CXX compiler: /nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0/bin/g++ - skipped
nomacs> -- Detecting CXX compile features
nomacs> -- Detecting CXX compile features - done
nomacs> -- Performing Test COMPILER_SUPPORTS_CXX11
nomacs> -- Performing Test COMPILER_SUPPORTS_CXX11 - Success
nomacs> -- Performing Test COMPILER_SUPPORTS_CXX0X
nomacs> -- Performing Test COMPILER_SUPPORTS_CXX0X - Success
nomacs> -- A release build (non-debug). Debugging outputs are silently ignored.
nomacs> -- Found PkgConfig: /nix/store/zdvrzlvzbn9ymb0z8na50w995j8np16z-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
nomacs> -- Checking for module 'exiv2>=0.27'
nomacs> --   Found exiv2, version 0.28.2
nomacs> -- exiv2 version by pkg-config: 0.28.2
nomacs> -- exiv2 contains exiv2.hpp, using it
nomacs> CMake Warning (dev) at /nix/store/jsbvb4gmfncj9ahfsr1qgjd26hwk75w3-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package):
nomacs>   Policy CMP0146 is not set: The FindCUDA module is removed.  Run "cmake
nomacs>   --help-policy CMP0146" for policy details.  Use the cmake_policy command to
nomacs>   set the policy and suppress this warning.
nomacs> 
nomacs> Call Stack (most recent call first):
nomacs>   /nix/store/jsbvb4gmfncj9ahfsr1qgjd26hwk75w3-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
nomacs>   cmake/Unix.cmake:41 (find_package)
nomacs>   CMakeLists.txt:121 (include)
nomacs> This warning is for project developers.  Use -Wno-dev to suppress it.
nomacs> 
nomacs> CMake Error at /nix/store/q1nssraba326p2kp6627hldd2bhg254c-cmake-3.29.2/share/cmake-3.29/Modules/FindCUDA.cmake:883 (message):
nomacs>   Specify CUDA_TOOLKIT_ROOT_DIR
nomacs> Call Stack (most recent call first):
nomacs>   /nix/store/jsbvb4gmfncj9ahfsr1qgjd26hwk75w3-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package)
nomacs>   /nix/store/jsbvb4gmfncj9ahfsr1qgjd26hwk75w3-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
nomacs>   cmake/Unix.cmake:41 (find_package)
nomacs>   CMakeLists.txt:121 (include)
nomacs> 
nomacs> 
nomacs> -- Configuring incomplete, errors occurred!
```
It seems that the nomacs hasn't detected the opencv4 correctly.

At least is not a good idea need to add CUDA to all packages that depend on opencv, no matter whether it truly needs CUDA.
