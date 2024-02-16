From: "Ciflire" <Ciflire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDL2 fails to create window
Date: Fri, 16 Feb 2024 13:02:06 +0000
Message-ID: <289279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289279
X-GitHub-Login: Ciflire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
SDL2 doesn't seem to able to create a window, building and running a game build on that will not run at all, crashing on startup

### Steps To Reproduce
Steps to reproduce the behavior:
I have an example project of a friend that seems to be able to reproduce the issue
1. `git clone https://github.com/Esteban795/DOOM-like.git`
2. `mkdir -p bin/`
3. `make build`
4. `make run`

### Expected behavior
I expect the executable to be able to run, and create the window

### Notify maintainers
@sternenseemann

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.3, NixOS, 24.05 (Uakari), 24.05.20240205.faf912b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos, nixpkgs"`
 - channels(ciflire): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289279
