From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: set gcc.arch = "armv6kz", gcc.fpu = "vfpv2" for raspberryPi
Date: Thu, 18 Jul 2024 12:24:43 +0000
Message-ID: <327778.c2236365814@nixpkgs.nixlore.dev>
In-Reply-To: <327778@nixpkgs.nixlore.dev>
References: <327778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327778#issuecomment-2236365814
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build github:tie/nixpkgs/c81d0d5c8c013f09e708e8379f252d3fca21b2ad#legacyPackages.x86_64-linux.pkgsCross.raspberryPi.nodejs` results into this build error 

```
error: builder for '/nix/store/1zybrnm373s0nmrlaixpkcl0r650ad8c-nodejs-armv6l-unknown-linux-gnueabihf-20.14.0.drv' failed with exit code 2;
       last 10 log lines:
       >                  [--libdir LIBDIR] [--without-v8-platform]
       >                  [--without-bundled-v8] [--verbose] [--v8-non-optimized-debug]
       >                  [--v8-with-dchecks] [--v8-lite-mode]
       >                  [--v8-enable-object-print] [--v8-disable-object-print]
       >                  [--v8-enable-hugepage] [--v8-enable-maglev]
       >                  [--v8-enable-short-builtin-calls]
       >                  [--v8-enable-snapshot-compression]
       >                  [--node-builtin-modules-path NODE_BUILTIN_MODULES_PATH]
       >                  [--node-snapshot-main NODE_SNAPSHOT_MAIN]
       > configure: error: argument --with-arm-fpu: invalid choice: 'vfpv2' (choose from 'vfp', 'vfpv3', 'vfpv3-d16', 'neon')
       For full logs, run 'nix log /nix/store/1zybrnm373s0nmrlaixpkcl0r650ad8c-nodejs-armv6l-unknown-linux-gnueabihf-20.14.0.drv'.
```
