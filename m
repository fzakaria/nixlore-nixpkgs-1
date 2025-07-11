From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [Backport release-25.05] zed-editor: 0.189.5 -> 0.193.3
Date: Fri, 11 Jul 2025 12:18:22 +0000
Message-ID: <424297.c3062097249@nixpkgs.nixlore.dev>
In-Reply-To: <424297@nixpkgs.nixlore.dev>
References: <424297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424297#issuecomment-3062097249
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424297`
Commit: `e0188a66fd778ecac69d2733e0cc7988e8908792`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- zed-editor
- zed-editor.remote_server

---

Error logs: `aarch64-darwin`

zed-editor
<pre>   Compiling documented v0.9.1
   Compiling objc2-audio-toolbox v0.3.1
   Compiling sqlformat v0.2.6
   Compiling ui_macros v0.1.0 (/nix/var/nix/builds/nix-build-zed-editor-0.193.3.drv-0/source/crates/ui_macros)
   Compiling util v0.1.0 (/nix/var/nix/builds/nix-build-zed-editor-0.193.3.drv-0/source/crates/util)
error[E0658]: use of unstable library feature `anonymous_pipe`
  --> crates/util/src/shell_env.rs:74:32
   |
74 |     let (mut reader, writer) = std::io::pipe()?;
   |                                ^^^^^^^^^^^^^
   |
   = note: see issue #127154 <https://github.com/rust-lang/rust/issues/127154> for more information

   Compiling livekit_api v0.1.0 (/nix/var/nix/builds/nix-build-zed-editor-0.193.3.drv-0/source/crates/livekit_api)
   Compiling coreaudio-rs v0.11.3
   Compiling simple_asn1 v0.6.3
   Compiling webrtc-sys v0.3.7 (https://github.com/zed-industries/livekit-rust-sdks?rev=80bb8f4c9112789f7c24cc98d8423010977806a6#80bb8f4c)
For more information about this error, try `rustc --explain E0658`.
error: could not compile `util` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
