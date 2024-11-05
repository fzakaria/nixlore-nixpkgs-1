From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: edk2
Date: Tue, 05 Nov 2024 07:22:54 +0000
Message-ID: <353769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353769
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `edk2`

### Build log
```
Cloning into '/nix/store/jc69815g0klp68bn16rbwy0ksl74pq8c-source/UnitTestFrameworkPkg/Library/SubhookLib/subhook'...
fatal: could not read Username for 'https://github.com': No such device or address
fatal: clone of 'https://github.com/Zeex/subhook.git' into submodule path '/nix/store/jc69815g0klp68bn16rbwy0ksl74pq8c-source/UnitTestFrameworkPkg/Library/SubhookLib/subhook' failed
Failed to clone 'UnitTestFrameworkPkg/Library/SubhookLib/subhook'. Retry scheduled
Cloning into '/nix/store/jc69815g0klp68bn16rbwy0ksl74pq8c-source/UnitTestFrameworkPkg/Library/SubhookLib/subhook'...
fatal: could not read Username for 'https://github.com': No such device or address
fatal: clone of 'https://github.com/Zeex/subhook.git' into submodule path '/nix/store/jc69815g0klp68bn16rbwy0ksl74pq8c-source/UnitTestFrameworkPkg/Library/SubhookLib/subhook' failed
Failed to clone 'UnitTestFrameworkPkg/Library/SubhookLib/subhook' a second time, aborting
```
### Additional context

The submodule repo has been deleted. Upstream switched to their own mirror: https://github.com/tianocore/edk2/commit/95d8a1c255cfb8e063d679930d08ca6426eb5701

### Notify maintainers

@mjoerg

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0-8-amd64, Ubuntu, 20.04.6 LTS (Focal Fossa), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.16.1`
 - nixpkgs: `/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353769
