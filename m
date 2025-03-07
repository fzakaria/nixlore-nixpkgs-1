From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] projectm: 3.1.12 -> 4.1.2 (split into libprojectm and projectm-sdl-cpp)
Date: Fri, 07 Mar 2025 13:10:54 +0000
Message-ID: <355064.c2706422251@nixpkgs.nixlore.dev>
In-Reply-To: <355064@nixpkgs.nixlore.dev>
References: <355064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355064#issuecomment-2706422251
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` 
$ nix build --file /nix/store/qmwhvwkihb10wm18j0z3lx4pn4q3lccz-nixpkgs-review-3.1.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/keenan/.cache/nixpkgs-review/pr-355064/nixpkgs nixpkgs-overlays=/tmp/tmpaxa__38t' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/keenan/.cache/nixpkgs-review/pr-355064/nixpkgs --argstr nixpkgs-config-path /tmp/tmpecavw10h.nix --argstr attrs-path /home/keenan/.cache/nixpkgs-review/pr-355064/attrs.nix
error: builder for '/nix/store/yq7lsq0xc80a8nfwhizk4ji4cza97b32-projectm-sdl-cpp-0-unstable-2024-08-07.drv' failed with exit code 1;
       last 37 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/vs84wchrjhrx5wvjskdfk02si6jr057d-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > fixing cmake files...
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/wq3n69p1liw8gmpcy8rn728p5mgqxmgi-projectm-sdl-cpp-0-unstable-2024-08-07/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/wq3n69p1liw8gmpcy8rn728p5mgqxmgi-projectm-sdl-cpp-0-unstable-2024-08-07/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/wq3n69p1liw8gmpcy8rn728p5mgqxmgi-projectm-sdl-cpp-0-unstable-2024-08-07/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/wq3n69p1liw8gmpcy8rn728p5mgqxmgi-projectm-sdl-cpp-0-unstable-2024-08-07/share/doc/projectMSDL -DCMAKE_INSTALL_INFODIR=/nix/store/wq3n69p1liw8gmpcy8rn728p5mgqxmgi-projectm-sdl-cpp-0-unstable-2024-08-07/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/wq3n69p1liw8gmpcy8rn728p5mgqxmgi-projectm-sdl-cpp-0-unstable-2024-08-07/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/wq3n69p1liw8gmpcy8rn728p5mgqxmgi-projectm-sdl-cpp-0-unstable-2024-08-07/include -DCMAKE_INSTALL_SBINDIR=/nix/store/wq3n69p1liw8gmpcy8rn728p5mgqxmgi-projectm-sdl-cpp-0-unstable-2024-08-07/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/wq3n69p1liw8gmpcy8rn728p5mgqxmgi-projectm-sdl-cpp-0-unstable-2024-08-07/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/wq3n69p1liw8gmpcy8rn728p5mgqxmgi-projectm-sdl-cpp-0-unstable-2024-08-07/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116/bin/strip -DCMAKE_RANLIB=/nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116/bin/ranlib -DCMAKE_AR=/nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/wq3n69p1liw8gmpcy8rn728p5mgqxmgi-projectm-sdl-cpp-0-unstable-2024-08-07 -DENABLE_DESKTOP_ICON:BOOL=FALSE
       > -- The C compiler identification is GNU 14.2.1
       > -- The CXX compiler identification is GNU 14.2.1
       > -- Detecting C compiler ABI info
       > -- Detecting C compiler ABI info - done
       > -- Check for working C compiler: /nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116/bin/gcc - skipped
       > -- Detecting C compile features
       > -- Detecting C compile features - done
       > -- Detecting CXX compiler ABI info
       > -- Detecting CXX compiler ABI info - done
       > -- Check for working CXX compiler: /nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116/bin/g++ - skipped
       > -- Detecting CXX compile features
       > -- Detecting CXX compile features - done
       > -- Found OpenGL: /nix/store/4yhzwb09jja7wfifhh0qv9d671gf0g8c-libglvnd-1.7.0/lib/libOpenGL.so
       > -- Found ZLIB: /nix/store/bb9h0qjkl5fh6yr48lw3930gdwvackh5-zlib-1.3.1/lib/libz.so (found version "1.3.1")
       > -- Found PCRE2: /nix/store/1ibgqrs6r9s5fx060k8siq0flgysp28a-pcre2-10.44/lib/libpcre2-8.so
       > CMake Error at /nix/store/01dapiw4pjrc9s0166dcyg9xkw0rv01z-cmake-3.31.5/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:233 (message):
       >   Could NOT find Utf8Proc (missing: UTF8PROC_LIBRARY UTF8PROC_INCLUDE_DIR)
       > Call Stack (most recent call first):
       >   /nix/store/01dapiw4pjrc9s0166dcyg9xkw0rv01z-cmake-3.31.5/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:603 (_FPHSA_FAILURE_MESSAGE)
       >   /nix/store/3a0wmmlas8cfjv5cr9rnzk07v984w243-poco-1.14.1-dev/lib/cmake/Poco/FindUtf8Proc.cmake:49 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
       >   /nix/store/01dapiw4pjrc9s0166dcyg9xkw0rv01z-cmake-3.31.5/share/cmake-3.31/Modules/CMakeFindDependencyMacro.cmake:76 (find_package)
       >   /nix/store/3a0wmmlas8cfjv5cr9rnzk07v984w243-poco-1.14.1-dev/lib/cmake/Poco/PocoFoundationConfig.cmake:6 (find_dependency)
       >   /nix/store/01dapiw4pjrc9s0166dcyg9xkw0rv01z-cmake-3.31.5/share/cmake-3.31/Modules/CMakeFindDependencyMacro.cmake:76 (find_package)
       >   /nix/store/3a0wmmlas8cfjv5cr9rnzk07v984w243-poco-1.14.1-dev/lib/cmake/Poco/PocoJSONConfig.cmake:2 (find_dependency)
       >   /nix/store/3a0wmmlas8cfjv5cr9rnzk07v984w243-poco-1.14.1-dev/lib/cmake/Poco/PocoConfig.cmake:29 (find_package)
       >   CMakeLists.txt:76 (find_package)
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/yq7lsq0xc80a8nfwhizk4ji4cza97b32-projectm-sdl-cpp-0-unstable-2024-08-07.drv'.
error: 1 dependencies of derivation '/nix/store/mpvywfh2hvf183dz13na4kwqa4qi5iw5-review-shell.drv' failed to build
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 355064`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- projectm-sdl-cpp

  :white_check_mark: 2 packages built:

- libprojectm
- projectm_3
