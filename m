From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: incus image import: Error: exec: "zstd": executable file not found in $PATH
Date: Fri, 18 Oct 2024 17:21:26 +0000
Message-ID: <349581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349581
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`incus image import` doesn't have `zstd` in its PATH.

It's trivial to use `zstd -d` as a second step, but the error message seems to indicate that `incus image import` supports zstd files.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `incus image import talos-v1.8.1.tar.zst --alias talos/1.8.1`
```
Error: exec: "zstd": executable file not found in $PATH
```
### Expected behavior

### Screenshots

### Additional context

### Notify maintainers

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.3, NixOS, 24.11 (Vicuna), 24.11.20241014.a3c0b3b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0-lixpre20240527-0b91a4b`
 - nixpkgs: `/run/current-system/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349581
