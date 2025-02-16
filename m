From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: 141 -> 143, switch to CMake build system
Date: Sun, 16 Feb 2025 20:25:09 +0000
Message-ID: <379702.rc1957406859@nixpkgs.nixlore.dev>
In-Reply-To: <379702@nixpkgs.nixlore.dev>
References: <379702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379702#discussion_r1957406859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ares/patches/darwin-build-fixes.patch b/pkgs/by-name/ar/ares/patches/darwin-build-fixes.patch
> @@ -0,0 +1,26 @@
> [...]
> +--- a/cmake/macos/helpers.cmake
> ++++ b/cmake/macos/helpers.cmake
> +@@ -35,7 +35,7 @@ function(ares_configure_executable target)
> +       endif()
> +     endif()
> + 
> +-    _bundle_dependencies(${target})
> ++    #_bundle_dependencies(${target})

```suggestion
```
