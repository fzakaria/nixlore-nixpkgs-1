From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_elfio:_3.10_=E2=86=92_3.12?=
Date: Thu, 27 Feb 2025 16:03:46 +0000
Message-ID: <385577.c2688408899@nixpkgs.nixlore.dev>
In-Reply-To: <385577@nixpkgs.nixlore.dev>
References: <385577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385577#issuecomment-2688408899
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
last 25 log lines:
       >
       >   shutting down connection #0
       >
       >
       >
       >           --- LOG END ---
       >
       >
       >
       >
       > make[2]: *** [CMakeFiles/googletest-populate.dir/build.make:100: googletest-populate-prefix/src/googletest-populate-stamp/googletest-populate-download] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/googletest-populate.dir/all] Error 2
       > make: *** [Makefile:91: all] Error 2
       > 
       > CMake Error at /nix/store/q1vp1xfvx8wqr5hwdywf6hx19fxsi22s-cmake-3.31.5/share/cmake-3.31/Modules/FetchContent.cmake:1918 (message):
       >   Build step for googletest failed: 2
       > Call Stack (most recent call first):
       >   /nix/store/q1vp1xfvx8wqr5hwdywf6hx19fxsi22s-cmake-3.31.5/share/cmake-3.31/Modules/FetchContent.cmake:1609 (__FetchContent_populateSubbuild)
       >   /nix/store/q1vp1xfvx8wqr5hwdywf6hx19fxsi22s-cmake-3.31.5/share/cmake-3.31/Modules/FetchContent.cmake:2145:EVAL:2 (__FetchContent_doPopulation)
       >   /nix/store/q1vp1xfvx8wqr5hwdywf6hx19fxsi22s-cmake-3.31.5/share/cmake-3.31/Modules/FetchContent.cmake:2145 (cmake_language)
       >   /nix/store/q1vp1xfvx8wqr5hwdywf6hx19fxsi22s-cmake-3.31.5/share/cmake-3.31/Modules/FetchContent.cmake:2384 (__FetchContent_Populate)
       >   tests/CMakeLists.txt:20 (FetchContent_MakeAvailable)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/hccy144k877k22yk7jm9clpip964bs14-elfio-3.12.drv'.
```
