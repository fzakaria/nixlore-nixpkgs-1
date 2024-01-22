From: "stgarf" <stgarf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yubikey-manager-qt: support Darwin
Date: Mon, 22 Jan 2024 03:31:55 +0000
Message-ID: <282775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282775
X-GitHub-Login: stgarf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not that the package is out-of-date but it's that it doesn't support the macOS architectures.

Precompiled macOS binaries are on the same [releases page](https://developers.yubico.com/yubikey-manager-qt/Releases/) that holds the source code this nix package grabs to compile for Linux.

(I just started using Nix and if I knew how to make this package support multi-arch I'd attach a PR to this issue, sorry, maybe soon though!)

EDIT: Link to [package definition in nixpkgs](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/tools/misc/yubikey-manager-qt/default.nix#L84).

- Package name: yubikey-manager-qt
- Latest released version: 1.2.5

- Current version on the unstable channel: 1.2.5
- Current version on the stable/release channel: 1.2.5
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@avdv (maintainer, last commit 4 years ago), @ryantm (his robot last touched the file most recently)

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282775
