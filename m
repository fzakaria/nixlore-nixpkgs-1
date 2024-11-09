From: "atalii" <atalii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnat fails to build on aarch64-linux
Date: Sat, 09 Nov 2024 20:05:27 +0000
Message-ID: <354837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354837
X-GitHub-Login: atalii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

While GNAT works fine on x86_64-linux, it fails on aarch64-linux.

### Steps To Reproduce
1.`nix-shell -p gnat` on an Arm machine.

### Expected behavior

gnat should be working and in `$PATH`.

Instead, we get that aarch64-linux is unsupported `while evaluating attribute 'cc' of derivation 'gnat-wrapper-12.3.0'`.

### Notify maintainers

@sternenseemann

(I believe you're the maintainer for GNAT. If not, apologies for the ping!)

### Metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.05 (Uakari), 24.05.20241107.83fb6c0`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `not found`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354837
