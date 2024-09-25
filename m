From: "szmarczak" <szmarczak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS installer dropdowns close with click up instead of separate click
Date: Wed, 25 Sep 2024 18:33:37 +0000
Message-ID: <344496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344496
X-GitHub-Login: szmarczak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

https://github.com/user-attachments/assets/a7a9bd87-5153-4e66-9c10-52981942cc3e

### Steps To Reproduce

Steps to reproduce the behavior:
1. https://channels.nixos.org/nixos-24.05/latest-nixos-gnome-x86_64-linux.iso
2. Rufus onto pendrive, GPT (UEFI).
3. Boot NixOS.
4. Open Installer.
5. Visit `Keyboard`.
6. Press the `Keyboard model` dropdown.

### Expected behavior

To close the dropdown, a separate click should be needed.

### Additional context

Instead, it closes immediately as I let my finger go off the mouse.

### Notify maintainers

no idea who to notify

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.05 (Uakari), 24.05.5266.babc25a577c3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - channels(root): `"nixos-24.05.5266.babc25a577c3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344496
