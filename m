From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncspot: 1.2.2 -> 1.3.0
Date: Tue, 08 Jul 2025 13:16:54 +0000
Message-ID: <423452.c3048932777@nixpkgs.nixlore.dev>
In-Reply-To: <423452@nixpkgs.nixlore.dev>
References: <423452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423452#issuecomment-3048932777
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423452`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16144006478

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-423452-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4dlkdp2rfsvcdy1fg3djzyqrb24p5v3j-ncspot-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-423452-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3rrbn9dwdvvwjkgagvwdlcvlffd5k3bb-ncspot-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ncspot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ncspot

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ncspot

---

Error logs: `x86_64-darwin`

ncspot
<pre>  CFLAGS_x86_64-apple-darwin = None
  CARGO_ENCODED_RUSTFLAGS = Some()
  cargo:warning=Warning: supplying the --target x86_64-apple-macosx != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/3GDDX0VD1ASSK/Cocoa-9E5IXEM8IGNG.pcm': 'No such file or directory'
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: could not build module 'Cocoa'
  cargo:warning=    1 | #import <Cocoa/Cocoa.h>
  cargo:warning=      |  ~~~~~~~^
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/3GDDX0VD1ASSK/CoreServices-17SKVUA3LL6PV.pcm': 'No such file or directory'
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/3GDDX0VD1ASSK/Foundation-2ENBCHSPKNJSP.pcm': 'No such file or directory'
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/3GDDX0VD1ASSK/ObjectiveC-3QZ06L4Q3DGRX.pcm': 'No such file or directory'
  cargo:warning=5 errors generated.

  --- stderr

  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL="C" "/nix/store/cpjrfk28hkjl7qxxamsc0v9sndj41wc1-clang-wrapper-19.1.7/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "--target=x86_64-apple-macosx" "-mmacosx-version-min=11.3" "-Wall" "-Wextra" "-fmodules" "-Wno-deprecated-declarations" "-mmacos-version-min=11.3" "-o" "/nix/build/nix-build-ncspot-1.3.0.drv-0/source/target/x86_64-apple-darwin/release/build/mac-notification-sys-2f3e8efd99247f22/out/54532c69c7c8f551-notify.o" "-c" "objc/notify.m"

warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ncspot

---

Error logs: `aarch64-darwin`

ncspot
<pre>  CFLAGS_aarch64-apple-darwin = None
  CARGO_ENCODED_RUSTFLAGS = Some()
  cargo:warning=Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/4T7GVDGG6FR8/Cocoa-3LET0Y4JSIGYB.pcm': 'No such file or directory'
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: could not build module 'Cocoa'
  cargo:warning=    1 | #import <Cocoa/Cocoa.h>
  cargo:warning=      |  ~~~~~~~^
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/4T7GVDGG6FR8/CoreServices-2FRA6J2R8ZJ6C.pcm': 'No such file or directory'
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/4T7GVDGG6FR8/Foundation-3NB7A3ORMRHT9.pcm': 'No such file or directory'
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/4T7GVDGG6FR8/ObjectiveC-1N5Z9IP7SV7P.pcm': 'No such file or directory'
  cargo:warning=5 errors generated.

  --- stderr

  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL="C" "/nix/store/1g645wydyvns7dy8gy27dq0n3rbkd712-clang-wrapper-19.1.7/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "--target=arm64-apple-macosx" "-mmacosx-version-min=11.3" "-Wall" "-Wextra" "-fmodules" "-Wno-deprecated-declarations" "-mmacos-version-min=11.3" "-o" "/nix/build/nix-build-ncspot-1.3.0.drv-0/source/target/aarch64-apple-darwin/release/build/mac-notification-sys-2162da5541993411/out/54532c69c7c8f551-notify.o" "-c" "objc/notify.m"

warning: build failed, waiting for other jobs to finish...</pre>
