From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pixel-font-builder
Date: Sat, 11 May 2024 04:42:29 +0000
Message-ID: <310751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310751
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

looking over broken python packages for ZHF and pixel-font-builder is missing a python module and needs a dependency relaxed.

Steps to reproduce the behavior:
1. build *pixel-font-builder"

### Build log

https://hydra.nixos.org/build/257387773/nixlog/1/tail
```
Checking runtime dependencies for pixel_font_builder-0.0.19-py3-none-any.whl
  - fonttools>=4.51.0 not satisfied by version 4.49.0
  - pcffont not installed
```
### Additional context

pcffont not part of nixpkgs
https://github.com/TakWolf/pcffont

would add it but no longer a maintainer

### Notify maintainers

@h7x4

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310751
