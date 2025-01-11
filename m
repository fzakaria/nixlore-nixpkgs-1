From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wealthfolio
Date: Sat, 11 Jan 2025 21:12:35 +0000
Message-ID: <373036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373036
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps to reproduce

Steps to reproduce the behavior:

1. build *wealthfolio*

## Build log

Build Log
```
       last 25 log lines:
       >    Compiling wealthfolio-app v1.0.22 (/build/source/src-tauri)
       >    Compiling async-trait v0.1.83
       >    Compiling dashmap v6.1.0
       >    Compiling fern v0.7.0
       >    Compiling os_pipe v1.2.1
       >    Compiling shared_child v1.0.1
       >    Compiling pango v0.18.3
       >    Compiling gdk-pixbuf v0.18.5
       >    Compiling soup3 v0.5.0
       >    Compiling minisign-verify v0.2.2
       >    Compiling dotenvy v0.15.7
       >    Compiling gdk v0.18.0
       >    Compiling gdkx11 v0.18.0
       >    Compiling webkit2gtk v2.0.1
       >    Compiling tao v0.30.8
       >    Compiling muda v0.15.1
       >    Compiling diesel v2.2.4
       >    Compiling rusqlite v0.32.1
       >    Compiling diesel_migrations v2.2.0
       >    Compiling wealthfolio_core v1.0.22 (/build/source/src-core)
       >     Finished `release` profile [optimized] target(s) in 2m 54s
       >     Built application at: /build/source/target/x86_64-unknown-linux-gnu/release/Wealthfolio
       >     Bundling Wealthfolio_1.0.22_amd64.deb (/build/source/target/x86_64-unknown-linux-gnu/release/bundle/deb/Wealthfolio_1.0.22_amd64.deb)
       >     Error failed to bundle project:
       >     - Unable to find a bundled project for the updater
```
## Additional context

nixpkgs @ 376250fab39653e93864b4dfd9ab161751fbe430

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.6-xanmod1, NixOS, 25.05 (Warbler), 25.05.20241231.8c60ad1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/nat/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/nat/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/nat/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nat/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/arqxm6ci4xzml4g52spynpzfqdw28gnb-gnome-settings-daemon-47.2/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/6dxshp2qaas92v7d36baf7y95q0v98dn-lix-2.91.1/share`
 - nixpkgs: `/nix/store/95v4bpzacycl70wlclpzc0b81pznl741-source`
```
## Notify maintainers

@kilianar

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373036
