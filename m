From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fteqw: desktop file, tools, fteqtv, master server, & plugins missing
Date: Thu, 25 Jul 2024 03:24:12 +0000
Message-ID: <329805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329805
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The fteqw package only installs the bare engine & is missing basically the entire rest of the software.

### Steps To Reproduce
Steps to reproduce the behavior:
1. ?

### Expected behavior
The package should build all of fteqw, including, but not limited to:
- engine plugins
- iqmtool
- image (CLI tool)
- fteqtv
- desktop file for the engine

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
CMake seems to be required to build the whole of fteqw. That can also be used to install the program, which should probably be used instead of the current `installPhase`.

### Notify maintainers
@necrophcodr

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.0, NixOS, 24.11 (Vicuna), 24.11pre655874.68c9ed8bbed9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329805
