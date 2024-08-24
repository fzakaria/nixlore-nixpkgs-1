From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qownnotes: 24.8.5 -> 24.8.6
Date: Sat, 24 Aug 2024 05:23:01 +0000
Message-ID: <336920.c2308124361@nixpkgs.nixlore.dev>
In-Reply-To: <336920@nixpkgs.nixlore.dev>
References: <336920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336920#issuecomment-2308124361
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 qownnotes build failed on aarch64-linux : https://logs.ofborg.org/?key=nixos/nixpkgs.336920&attempt_id=c693886f-dc78-4abe-9dd6-4578f5a5cdd4
```
-- Found WrapAtomic: TRUE
-- Checking for module 'botan-2'
--   Found botan-2, version 2.19.5
-- Found Botan2: botan-2 (found version "2.19.5")
Botan2_INCLUDE_DIRS /nix/store/xqixjxhp2pk8zsm3p4hvbl3v0yzj4608-botan-2.19.5-dev/include/botan-2
CMake Error at cmake/FindBotan2.cmake:42 (set_target_properties):
  set_target_properties called with incorrect number of arguments.
Call Stack (most recent call first):
  libraries/botan/CMakeLists.txt:21 (find_package)
Non-debug build configuration detected
CMake Deprecation Warning at libraries/qhotkey/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.
  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.
```
