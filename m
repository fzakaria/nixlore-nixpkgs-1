From: "miguelpduarte" <miguelpduarte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: cargo-tauri-v2
Date: Tue, 12 Nov 2024 16:41:42 +0000
Message-ID: <355468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355468
X-GitHub-Login: miguelpduarte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

[`tauri`](https://tauri.app) is an alternative to Electron that aims to produce slimmer, faster and more secure cross-platform apps, by leveraging the system's native WebViews (rather than shipping a full browser).

**Metadata**

* homepage URL: https://tauri.app/
* source URL: https://github.com/tauri-apps/tauri/tree/dev/crates/tauri-cli
* license: mit OR apache 2
* platforms: linux, darwin

`cargo-tauri` (aka `tauri-cli`) is already packaged in `nixpkgs`: https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/development/tools/rust/cargo-tauri/default.nix

However, `tauri`'s v2 introduces breaking changes, as well as new configuration format. Thus, I propose that we have `cargo-tauri_v2` in addition to `cargo-tauri`, much like what is done for different versions of `nodejs`.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355468
