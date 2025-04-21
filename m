From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Mon, 21 Apr 2025 03:05:17 +0000
Message-ID: <318226.c2817536833@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2817536833
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is there a reason this had to define a custom nix envvar, instead of just using the generic `CMAKE_SYSTEM_*` variables that already exist?

+ [CMAKE_SYSTEM_APPBUNDLE_PATH](https://cmake.org/cmake/help/latest/variable/CMAKE_SYSTEM_APPBUNDLE_PATH.html)
+ [CMAKE_SYSTEM_FRAMEWORK_PATH](https://cmake.org/cmake/help/latest/variable/CMAKE_SYSTEM_FRAMEWORK_PATH.html)
+ [CMAKE_SYSTEM_IGNORE_PATH](https://cmake.org/cmake/help/latest/variable/CMAKE_SYSTEM_IGNORE_PATH.html)
+ [CMAKE_SYSTEM_IGNORE_PREFIX_PATH](https://cmake.org/cmake/help/latest/variable/CMAKE_SYSTEM_IGNORE_PREFIX_PATH.html)
+ [CMAKE_SYSTEM_INCLUDE_PATH](https://cmake.org/cmake/help/latest/variable/CMAKE_SYSTEM_INCLUDE_PATH.html)
+ [CMAKE_SYSTEM_LIBRARY_PATH](https://cmake.org/cmake/help/latest/variable/CMAKE_SYSTEM_LIBRARY_PATH.html)
+ [CMAKE_SYSTEM_PREFIX_PATH](https://cmake.org/cmake/help/latest/variable/CMAKE_SYSTEM_PREFIX_PATH.html)
+ [CMAKE_SYSTEM_PROGRAM_PATH](https://cmake.org/cmake/help/latest/variable/CMAKE_SYSTEM_PROGRAM_PATH.html)
