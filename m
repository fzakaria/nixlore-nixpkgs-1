From: "wildwestrom" <wildwestrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: spatialite_tools
Date: Tue, 06 Aug 2024 13:02:07 +0000
Message-ID: <332723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332723
X-GitHub-Login: wildwestrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix run nixpkgs/master#spatialite_tools`

### Build log
https://gist.github.com/wildwestrom/0bdb6e0894eadd7ff90abe98a552034c

### Notify maintainers

@dotlambda
@sikmir
@afh

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
~
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.9, NixOS, 24.05 (Uakari), 24.05.20240309.3030f18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nix-ld, nixos"`
 - nixpkgs: `/nix/store/nra828scc8qs92b9pxra5csqzffb6hpl-source`


~ took 2s
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332723
