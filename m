From: "FavoritoHJS" <FavoritoHJS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice: offline help doesn't get added.
Date: Sat, 23 Dec 2023 23:47:56 +0000
Message-ID: <276400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276400
X-GitHub-Login: FavoritoHJS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Offline help is not available on Libreoffice, even though `withHelp` flag is enabled by default.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add libreoffice to the system packages
2. Notice the offline help is missing
3. Check the source for a potential setting, notice it's enabled by default and nothing ever touches it.
4. scream for 3 months unsure if this is PEBKAC or not

### Expected behavior
Have a toggle to build with help, or have a separate package that has the offline help.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
![image](https://github.com/NixOS/nixpkgs/assets/69703458/72dfecae-f226-48ce-9e4e-29f14af46c35)

### Notify maintainers

@7c6f434c (note: raskin leads to an unrelated org, rename?)
cc @vcunat @doronbehar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[hjs@nixfv:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.7, NixOS, 23.11 (Tapir), 23.11.2082.d02ffbbe834b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
PS: appears i got a double-zero issue id :D

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276400
