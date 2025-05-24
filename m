From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.14.0 -> 0.14.1
Date: Sat, 24 May 2025 01:47:54 +0000
Message-ID: <410322.c2906278949@nixpkgs.nixlore.dev>
In-Reply-To: <410322@nixpkgs.nixlore.dev>
References: <410322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410322#issuecomment-2906278949
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 410322`
Commit: `8830d09fc5367dfb1e580cdd9ec0d6309b036b07`

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- backlight-auto
- fancy-cat
- findup

  :x: 1 package failed to build:

- rivercarro

  :white_check_mark: 17 packages built:

- arocc (aroccPackages.latest)
- aroccPackages.latest-unwrapped
- aroccStdenv
- blackshades
- cargo-zigbuild
- creek
- lsr
- ncdu
- outfieldr
- river
- river.man
- waylock
- zig (zig_0_14)
- zig.doc (zig_0_14.doc)
- zigStdenv
- zls
- zon2nix

---

Error logs: `aarch64-linux`

rivercarro
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/xdk7j8qk0rvsdrikyfmpiizqxiib5ykm-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
zig build flags: -Dcpu=baseline --release=safe
thread 248 panic: reached unreachable code
Panicked during a panic. Aborting.
error: the following build command crashed:
/build/source/zig-cache/o/c0827d84e9294bf345021a8ce499b45b/build /nix/store/djsz569qhnh8yg8gzp81nn462sljwfjf-zig-0.12.1/bin/zig /build/source /build/source/zig-cache /build/tmp.qaUZbWfLfi --seed 0x78d75b3b -Zcc8307e25ab53ff4 -Dcpu=baseline --release=safe --verbose</pre>
