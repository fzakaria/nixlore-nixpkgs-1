From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.1.7 -> 0.1.9
Date: Sat, 18 Nov 2023 23:08:42 +0000
Message-ID: <267486.c1817672498@nixpkgs.nixlore.dev>
In-Reply-To: <267486@nixpkgs.nixlore.dev>
References: <267486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267486#issuecomment-1817672498
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a build error when running nixpkgs-review

```
error: builder for '/nix/store/0sy8qxjyjh70lzip16gb27dmb7j0nilw-llama-cpp-1483.drv' failed with exit code 1;
       last 10 log lines:
       > -- Checking for module 'openblas'
       > --   No package 'openblas' found
       > CMake Error at /nix/store/vnhl4zdy7igx9gd3q1d548vwzz15a9ma-cmake-3.27.7/share/cmake-3.27/Modules/FindPkgConfig.cmake:607 (message):
       >   A required package was not found
       > Call Stack (most recent call first):
       >   /nix/store/vnhl4zdy7igx9gd3q1d548vwzz15a9ma-cmake-3.27.7/share/cmake-3.27/Modules/FindPkgConfig.cmake:829 (_pkg_check_modules_internal)
       >   CMakeLists.txt:193 (pkg_check_modules)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/0sy8qxjyjh70lzip16gb27dmb7j0nilw-llama-cpp-1483.drv'.
```
