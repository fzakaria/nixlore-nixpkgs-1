From: "imoBooze" <imoBooze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fooyin
Date: Sun, 06 Oct 2024 21:48:08 +0000
Message-ID: <346953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346953
X-GitHub-Login: imoBooze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Install fooyin after [bf2f2c6](https://github.com/NixOS/nixpkgs/commit/bf2f2c692c577c3997f2afd3c0fb558f7e69eae6).

### Build log
```
`error: Package ‘libvgm-0-unstable-2024-06-08’ in /nix/store/sdzpqjwx7pdx6lsq6llyfqqf7hspp83c-source/pkgs/development/libraries/libvgm/default.nix:113 has an unfree license (‘unfree’), refusing to evaluate.`
```
### Additional context

Version 0.7.0 builds fine. The requirement of `libvgm` in version 0.7.2 causes the build to fail as I have unfree packages disabled. Is there any way around this other than enabling unfree packages? Fooyin itself is under the GPL-3.0 license.

### Notify maintainers

@peterhoeg

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.9-zen1, NixOS, 24.11 (Vicuna), 24.11.20241001.27e30d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/lryfc8mhk1czqsa421di2y5nzz5c3b8m-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346953
