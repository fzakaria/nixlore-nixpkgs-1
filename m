From: "toimine" <toimine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenRCT2 0.4.11 can't play the new title screen music
Date: Thu, 30 May 2024 12:31:23 +0000
Message-ID: <315875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315875
X-GitHub-Login: toimine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Recently the game got an extra menu theme that is selected by default. However, when I try it, I hear nothing but guest noises. I also tried the Flatpak version, and it did play the song, so something must have gone wrong with this version.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Follow this guide to install OpenRCT2 from the unstable repos https://discourse.nixos.org/t/installing-only-a-single-package-from-unstable/5598/4 (replace the text between \<these\> with nixos-unstable)
2. Open it (you also need a Rollercoaster Tycoon 2 installation to play the game)
3. Listen to silence and guest sounds

### Expected behavior
Normally you'd hear this https://www.youtube.com/watch?v=PDB38MNFvnQ

### Screenshots
![Maim_Screenshot_2024-05-30_17:25:31](https://github.com/NixOS/nixpkgs/assets/62563494/46589567-bacc-48e2-8b4a-0240dcd4738b)

### Additional context
The game doesn't mention anything at all if you run it from the terminal. Also, here's my configuration.nix, in case I'm secretly missing some audio library: [configuration.nix.txt](https://github.com/NixOS/nixpkgs/files/15499970/configuration.nix.txt)

### Notify maintainers

@oxzi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[toimine@adjklfasjga:~/Рабочий стол]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.91, NixOS, 23.11 (Tapir), 23.11.7313.9d29cd266ceb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315875
