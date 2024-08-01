From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Thu, 01 Aug 2024 23:05:23 +0000
Message-ID: <330303.c2264169967@nixpkgs.nixlore.dev>
In-Reply-To: <330303@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#issuecomment-2264169967
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed there's some issue with intel darwin:
```
[ 70%] Building CXX object plugins/builtin/CMakeFiles/builtin.dir/source/content/providers/process_memory_provider.cpp.o
/tmp/nix-build-imhex-1.35.3.drv-0/ImHex-source-1.35.3/plugins/builtin/source/content/providers/process_memory_provider.cpp:12:14: fatal error: 'mach/arm/kern_return.h' file not found
   12 |     #include <mach/arm/kern_return.h>
      |              ^~~~~~~~~~~~~~~~~~~~~~~~
```
https://logs.ofborg.org/?key=nixos/nixpkgs.330303&attempt_id=6668866b-7e4a-48c4-ae13-770b40e37afd
(don't have one locally to confirm/debug)
