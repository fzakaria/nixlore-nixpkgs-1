From: "TheOnlyMrCat" <TheOnlyMrCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: git-branchless 0.8.0
Date: Mon, 25 Mar 2024 22:04:47 +0000
Message-ID: <299029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299029
X-GitHub-Login: TheOnlyMrCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. checkout `nixos-unstable` (nixpkgs commit `20f77aa09916374aa3141cbc605c955626762c9a`).
1. build `git-branchless`.

### Build log

https://gist.github.com/TheOnlyMrCat/2fce8f0d56b384163153f1f53d435456

### Additional context

Also failed on [Hydra](https://hydra.nixos.org/build/253622537).

### Notify maintainers

@msfjarvis @nh2 @hmenke

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0, NixOS, 24.05 (Uakari), 24.05.20240314.d691274`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/9mf8fkjw3vw1gm4s6j5fqlwrv5wf2knf-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299029
