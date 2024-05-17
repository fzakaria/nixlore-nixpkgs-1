From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ifcopenshell build is broken
Date: Fri, 17 May 2024 07:17:56 +0000
Message-ID: <312380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312380
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The build of ifcopenshell is broken, see https://hydra.nixos.org/job/nixpkgs/trunk/ifcopenshell.aarch64-linux

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-env -iA ifcopenshell

fails.

The current error (but I have already fixed this one):
```
CMake Error at /build/source/src/svgfill/CMakeLists.txt:53 (message):
  Unable to find GMP library files, aborting
```
### Expected behavior
The build is downloaded from cache.nixos.org OR it compiles successfully

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@fehnomenal

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.87, NixOS, 23.11 (Tapir), 23.11.20240424.dd37924`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312380
