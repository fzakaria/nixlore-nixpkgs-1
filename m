From: "satler-git" <satler-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: shuttle
Date: Thu, 05 Dec 2024 03:40:15 +0000
Message-ID: <361954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361954
X-GitHub-Login: satler-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

nixpkgs already has `cargo-shuttle`.
but the package only outputs `cargo-shuttle` (without the `shuttle` command).

This is declared here.

https://github.com/NixOS/nixpkgs/blob/b681065d0919f7eb5309a93cea2cfa84dec9aa88/pkgs/by-name/ca/cargo-shuttle/package.nix#L45-L48

If you install by running `cargo install cargo-shuttle`, you will have both `cargo-shuttle` and `shuttle` commands.

Quoted from [shuttle.dev Docs](https://docs.shuttle.dev/getting-started/installation)
> After installation, you will have two commands: shuttle and cargo shuttle.
> `shuttle` is used for interacting with the NEW `shuttle.dev` platform.
> `cargo shuttle` is used for interacting with the `shuttle.rs` platform.
> This documentation covers the NEW `shuttle.dev` platform. Go to [docs.shuttle.rs](https://docs.shuttle.rs/) to view the docs for the shuttle.rs platform.

Note: nixpkgs already has a package named `shuttle` (this is not the same with both `cargo-shuttle` and `shuttle` commands), so the package name will be like `shuttle-cli` (If you package it differently from `cargo-shuttle`.).

## Metadata

* homepage URL: https://shuttle.dev/
* source URL: https://github.com/shuttle-hq/shuttle
* license: Apache-2.0
* platforms: unix, linux, darwin
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361954
