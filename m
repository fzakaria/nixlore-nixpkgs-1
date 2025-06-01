From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-25.05] {overlayed,veloren,weylus,rustdesk-server,xplorer,doctave}: don't vendor Cargo.lock
Date: Sun, 01 Jun 2025 08:00:49 +0000
Message-ID: <408715.c2926770505@nixpkgs.nixlore.dev>
In-Reply-To: <408715@nixpkgs.nixlore.dev>
References: <408715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408715#issuecomment-2926770505
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 408715`
Commit: `f70fccc1738f34eebf5c34bcd834177d3d3da8c2`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- veloren

  :white_check_mark: 5 packages built:

- doctave
- overlayed
- rustdesk-server
- weylus
- xplorer

---
### `aarch64-linux`

  :x: 1 package failed to build:

- veloren

  :white_check_mark: 5 packages built:

- doctave
- overlayed
- rustdesk-server
- weylus
- xplorer

---
### `x86_64-darwin`

  :white_check_mark: 3 packages built:

- doctave
- rustdesk-server
- weylus

---
### `aarch64-darwin`

  :white_check_mark: 3 packages built:

- doctave
- rustdesk-server
- weylus

---

Error logs: `x86_64-linux`

veloren
<pre>   Compiling nougat-proc_macros v0.2.4
   Compiling shred-derive v0.7.0
   Compiling specs-derive v0.4.1 (https://github.com/amethyst/specs.git?rev=4e2da1df29ee840baa9b936593c45592b7c9ae27#4e2da1df)
   Compiling strum_macros v0.24.3
   Compiling libsqlite3-sys v0.27.0
   Compiling semver v0.9.0
   Compiling serde_derive v1.0.197
   Compiling thiserror-impl v1.0.58
   Compiling tracing-attributes v0.1.27
   Compiling bytemuck_derive v1.6.0
   Compiling futures-macro v0.3.30
   Compiling tokio-macros v2.2.0
   Compiling wasmtime-versioned-export-macros v17.0.2
   Compiling enum-map-derive v0.17.0
   Compiling serde_repr v0.1.18
   Compiling num-derive v0.4.2
   Compiling wayland-cursor v0.29.5
For more information about this error, try `rustc --explain E0282`.
error: could not compile `time` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---

Error logs: `aarch64-linux`

veloren
<pre>   Compiling lru-cache v0.1.2
   Compiling nix v0.23.2
   Compiling signal-hook-registry v1.4.1
   Compiling stb_truetype v0.3.1
   Compiling hashlink v0.8.4
   Compiling as-raw-xcb-connection v1.0.1
   Compiling rand v0.7.3
   Compiling regex-automata v0.1.10
   Compiling quote v0.6.13
   Compiling strsim v0.11.0
   Compiling ecolor v0.23.0
   Compiling clap_lex v0.7.0
   Compiling heck v0.5.0
   Compiling nohash-hasher v0.2.0
   Compiling cpal v0.13.5
   Compiling fixedbitset v0.1.9
For more information about this error, try `rustc --explain E0282`.
error: could not compile `time` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
error: could not compile `time` (lib) due to 1 previous error</pre>

---

`veloren` seems to already be broken on release-25.05 right now.
