From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: 4.4 -> 4.5
Date: Wed, 16 Jul 2025 09:17:28 +0000
Message-ID: <415996.c3077703696@nixpkgs.nixlore.dev>
In-Reply-To: <415996@nixpkgs.nixlore.dev>
References: <415996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415996#issuecomment-3077703696
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415996`
Commit: `8eb4cf4c036102a4c67bf28bcb0d9095f72a1525`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- blender

---

Error logs: `x86_64-darwin`

blender
<pre>-- Looking for malloc_stats
-- Looking for malloc_stats - not found
-- Looking for include file execinfo.h
-- Looking for include file execinfo.h - found
-- Performing Test SUPPORT_NEON_BUILD
-- Performing Test SUPPORT_NEON_BUILD - Failed
-- Performing Test SUPPORT_SSE42_BUILD
-- Performing Test SUPPORT_SSE42_BUILD - Success
-- Found ZLIB: /nix/store/72bfhknpvdllw9ll5bd72qqg8pj82km8-zlib-1.3.1/lib/libz.dylib (found version "1.3.1")
-- Found BZip2: /nix/store/8yaaqa15wp4vz5vfd19vh97cyncxc88h-bzip2-1.0.8/lib/libbz2.dylib (found version "1.0.8")
-- Looking for BZ2_bzCompressInit
-- Looking for BZ2_bzCompressInit - found
-- Found OpenAL: /nix/store/2icsl2j0v5gwb9p3ay913wlzdmzhp9bf-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenAL.framework
CMake Error at build_files/cmake/platform/platform_apple.cmake:58 (message):
  Mac OSX requires pre-compiled libs at: '/does-not-exist'
Call Stack (most recent call first):
  CMakeLists.txt:1580 (include)

-- Configuring incomplete, errors occurred!</pre>
