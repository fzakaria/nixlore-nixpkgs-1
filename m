From: "Anifyuli" <Anifyuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME Power Modes in Quick Settings not appear in latest build & consider updating to GNOME 46.5
Date: Fri, 11 Oct 2024 03:52:04 +0000
Message-ID: <347837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347837
X-GitHub-Login: Anifyuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
GNOME power modes in quick settings not appear in latest build of NixOS unstable channel, and updating to 46.5 for latest bugfix from upstream.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Updating to latest build
2. Open quick settings
3. Power modes not appear in quick settings

### Expected behavior
It still appear in latest build

### Screenshots
![image](https://github.com/user-attachments/assets/c9665895-1b30-4ba2-ab9c-07e56d07168e)

### Additional context
I wish GNOME maintainer can fix this problem soon & update GNOME in NixOS to 46.5

### Notify maintainers
@bobby285271 @hedning @jtojnar @dasj19

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[anifyuli@ThinkPad-X280:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.11 (Vicuna), 24.11.20241009.5633bcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/60sn02zhawl3kwn0r515zff3h6hg6ydz-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347837
