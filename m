From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.desktop-notifications: init at 1.2.11
Date: Fri, 13 Jun 2025 22:25:42 +0000
Message-ID: <416331.c2971865590@nixpkgs.nixlore.dev>
In-Reply-To: <416331@nixpkgs.nixlore.dev>
References: <416331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416331#issuecomment-2971865590
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416331`
Commit: `d69d82c549c4cf5a8a6f1d5bbedd4be4e9b75d0b`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nushellPlugins.desktop-notifications

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nushellPlugins.desktop-notifications

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- nushellPlugins.desktop-notifications

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- nushellPlugins.desktop-notifications

---

Error logs: `x86_64-darwin`

nushellPlugins.desktop-notifications
<pre>  CFLAGS = None
  CARGO_ENCODED_RUSTFLAGS = Some(-Ctarget-feature=-crt-static)
  cargo:warning=Warning: supplying the --target x86_64-apple-macosx != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/3HBMBG7RG1DM5/Cocoa-1OAIM8QTB2UTV.pcm': 'No such file or directory'
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: could not build module 'Cocoa'
  cargo:warning=    1 | #import <Cocoa/Cocoa.h>
  cargo:warning=      |  ~~~~~~~^
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/3HBMBG7RG1DM5/CoreServices-VPKCXQNMS1KE.pcm': 'No such file or directory'
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/3HBMBG7RG1DM5/Foundation-LIZ6888D0WO3.pcm': 'No such file or directory'
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/3HBMBG7RG1DM5/ObjectiveC-21EN614CLIH3H.pcm': 'No such file or directory'
  cargo:warning=5 errors generated.

  --- stderr

  error occurred in cc-rs: Command env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL="C" "/nix/store/cm1kj0v0xpsql7fww3hv7f3z930k2fnw-clang-wrapper-19.1.7/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "--target=x86_64-apple-macosx" "-mmacosx-version-min=11.3" "-Wall" "-Wextra" "-fmodules" "-Wno-deprecated-declarations" "-mmacos-version-min=11.3" "-o" "/private/tmp/nix-build-nu_plugin_desktop_notifications-1.2.11-unstable-2025-05-05.drv-1/source/target/x86_64-apple-darwin/release/build/mac-notification-sys-e2355c850adf0796/out/54532c69c7c8f551-notify.o" "-c" "objc/notify.m" with args cc did not execute successfully (status code exit status: 1).

warning: build failed, waiting for other jobs to finish...</pre>

---

Error logs: `aarch64-darwin`

nushellPlugins.desktop-notifications
<pre>  CFLAGS = None
  CARGO_ENCODED_RUSTFLAGS = Some(-Ctarget-feature=-crt-static)
  cargo:warning=Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/VPZ41XWYX6HD/Cocoa-386NJX2G9ZHA4.pcm': 'No such file or directory'
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: could not build module 'Cocoa'
  cargo:warning=    1 | #import <Cocoa/Cocoa.h>
  cargo:warning=      |  ~~~~~~~^
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/VPZ41XWYX6HD/CoreServices-P7HEQGQ3R0EP.pcm': 'No such file or directory'
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/VPZ41XWYX6HD/Foundation-2QP4YOA87HD1H.pcm': 'No such file or directory'
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/VPZ41XWYX6HD/ObjectiveC-7ITS4SEVUITZ.pcm': 'No such file or directory'
  cargo:warning=5 errors generated.

  --- stderr

  error occurred in cc-rs: Command env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL="C" "/nix/store/cvhbqa01i5yy7xmmpqp1hbnvq7kpvgsx-clang-wrapper-19.1.7/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "--target=arm64-apple-macosx" "-mmacosx-version-min=11.3" "-Wall" "-Wextra" "-fmodules" "-Wno-deprecated-declarations" "-mmacos-version-min=11.3" "-o" "/private/tmp/nix-build-nu_plugin_desktop_notifications-1.2.11-unstable-2025-05-05.drv-0/source/target/aarch64-apple-darwin/release/build/mac-notification-sys-961b12e192365559/out/54532c69c7c8f551-notify.o" "-c" "objc/notify.m" with args cc did not execute successfully (status code exit status: 1).

warning: build failed, waiting for other jobs to finish...</pre>
