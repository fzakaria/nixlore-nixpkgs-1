From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luau-lsp: init at 1.45.0
Date: Tue, 06 May 2025 17:53:36 +0000
Message-ID: <395892.c2855443314@nixpkgs.nixlore.dev>
In-Reply-To: <395892@nixpkgs.nixlore.dev>
References: <395892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395892#issuecomment-2855443314
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       last 25 log lines:
       > CMake Error at /nix/store/p9w37j80q80qid636hpgdwpknmrya75h-cmake-3.31.5/share/cmake-3.31/Modules/FetchContent.cmake:1906 (message):
       >   CMake step for protobuf failed: 1
       > Call Stack (most recent call first):
       >   /nix/store/p9w37j80q80qid636hpgdwpknmrya75h-cmake-3.31.5/share/cmake-3.31/Modules/FetchContent.cmake:1609 (__FetchContent_populateSubbuild)
       >   /nix/store/p9w37j80q80qid636hpgdwpknmrya75h-cmake-3.31.5/share/cmake-3.31/Modules/FetchContent.cmake:2145:EVAL:2 (__FetchContent_doPopulation)
       >   /nix/store/p9w37j80q80qid636hpgdwpknmrya75h-cmake-3.31.5/share/cmake-3.31/Modules/FetchContent.cmake:2145 (cmake_language)
       >   /nix/store/p9w37j80q80qid636hpgdwpknmrya75h-cmake-3.31.5/share/cmake-3.31/Modules/FetchContent.cmake:2384 (__FetchContent_Populate)
       >   luau/fuzz/CMakeLists.txt
       >   luau/fuzz/CMakeLists.txt:68 (find_package)
       >
       >
       > CMake Error at luau/fuzz/CMakeLists.txt:68 (find_package):
       >   Could not find a package configuration file provided by "Protobuf" with any
       >   of the following names:
       >
       >     ProtobufConfig.cmake
       >     protobuf-config.cmake
       >
       >   Add the installation prefix of "Protobuf" to CMAKE_PREFIX_PATH or set
       >   "Protobuf_DIR" to a directory containing one of the above files.  If
       >   "Protobuf" provides a separate development package or SDK, be sure it has
       >   been installed.
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/w9ryd8jgnzkc3l73mavavgrw6jzkih4w-luau-lsp-1.45.0.drv
error: builder for '/nix/store/w9ryd8jgnzkc3l73mavavgrw6jzkih4w-luau-lsp-1.45.0.drv' failed with exit code 1
[0 built (2 failed), 0.0 MiB DL]
```
