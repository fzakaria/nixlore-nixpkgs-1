From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix flake check fails to set localSystem
Date: Sat, 30 Mar 2024 22:58:04 +0000
Message-ID: <300339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300339
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nix flake check nixpkgs` fails without --impure because of being unable to get localSystem form builtins.currentSystem

### Steps To Reproduce
Steps to reproduce the behavior:
`nix flake check nixpkgs`

### Expected behavior
check completes successfully.
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.2, NixOS, 24.05 (Uakari), 24.05.20240327.38760f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/0njs708nib1ad96grmxaaqfgriw3jk12-90dajdi85ysds27xjz5n2slcxasll9hf-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300339
