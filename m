From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: fix runtime crash by adding missing wayland-scanner, enable strict build options
Date: Fri, 06 Sep 2024 21:00:42 +0000
Message-ID: <340100.c2334803076@nixpkgs.nixlore.dev>
In-Reply-To: <340100@nixpkgs.nixlore.dev>
References: <340100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340100#issuecomment-2334803076
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
3 packages failed to build:
blender blender-hip blendfarm
```

```
-- Could NOT find OptiX (missing: OPTIX_INCLUDE_DIR) (Required is at least version "7.3.0")
CMake Error at build_files/cmake/macros.cmake:1408 (message):
  OptiX required but not found
Call Stack (most recent call first):
  intern/cycles/CMakeLists.txt:284 (set_and_warn_library_found)
```
