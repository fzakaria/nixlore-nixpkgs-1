From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: text-engine
Date: Fri, 27 Dec 2024 22:24:01 +0000
Message-ID: <368664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368664
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build text-engine

## Build log

nix log /nix/store/d3qiiv386z3nz425xg9z5f6r71nkba2n-text-engine-0.1.1.drv

Build Log
nix log /nix/store/d3qiiv386z3nz425xg9z5f6r71nkba2n-text-engine-0.1.1.drv | grep error
```
../src/layout/layout-box.c:114:62: error: passing argument 1 of 'g_type_name_from_instance' from incompatible pointer type [-Wincompatible-pointer-types]
../src/layout/layout.c:99:68: error: passing argument 1 of 'g_type_name_from_instance' from incompatible pointer type [-Wincompatible-pointer-types]
../src/layout/layout.c:110:69: error: passing argument 1 of 'g_type_name_from_instance' from incompatible pointer type [-Wincompatible-pointer-types]
../src/layout/layout.c:120:60: error: passing argument 1 of 'g_type_name_from_instance' from incompatible pointer type [-Wincompatible-pointer-types]
../src/ui/display.c:123:44: error: passing argument 2 of 'layout_snapshot_recursive' from incompatible pointer type [-Wincompatible-pointer-types]

```
## Additional context

## Metadata

## Notify maintainers

@foo-dogsquared

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368664
