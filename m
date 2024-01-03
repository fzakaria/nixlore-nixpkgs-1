From: "jayveesea" <jayveesea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: micromamba not running correctly
Date: Wed, 03 Jan 2024 02:10:45 +0000
Message-ID: <278397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278397
X-GitHub-Login: jayveesea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
trying to run micromamba with the [instructions from wiki](https://nixos.wiki/wiki/Python#micromamba) and get this error when running my `mambashell.nix`:

> error    libmamba Overwriting root prefix is not permitted
> critical libmamba Aborting.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install [micromamba](https://search.nixos.org/packages?channel=23.11&show=micromamba&from=0&size=50&sort=relevance&type=packages&query=micromamba)
2. setup a `shell.nix` as described [here](https://nixos.wiki/wiki/Python#micromamba).  I called mine `mambashell.nix`
3. run `nix-shell mambashell.nix`

### Expected behavior
was expecting to be put into a mamba environment

### Screenshots
na

### Additional context
https://discourse.nixos.org/t/nix-shell-with-micromamba-and-fhs/25464/8

### Notify maintainers
@mausch

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 23.11 (Tapir), 23.11.2130.d65bceaee0fb`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/278397
