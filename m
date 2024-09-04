From: "pacjo" <pacjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: moonlight-qt: incorrect window decorations on GNOME (nixos unstable)
Date: Wed, 04 Sep 2024 19:11:42 +0000
Message-ID: <339608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339608
X-GitHub-Login: pacjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Window decorations look broken on gnome 46, NixOS 24.05, moonlight-qt from nixos-unstable)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open moonlight

### Expected behavior

Moonlight would use proper GNOME decorations.

### Screenshots

nixos-unstable:
![Screenshot from 2024-09-04 21-01-57](https://github.com/user-attachments/assets/6f7ceda7-bcc1-45ae-89a1-29f01d231659)
flatpak (appimage and version from 24.05 look the same):
![Screenshot from 2024-09-04 21-02-09](https://github.com/user-attachments/assets/fae4b890-e1e1-480f-9f78-286e7ee89735)

### Additional context
It worked fine some versions ago, might have been before move to qt6, but I'm not sure.

Running `nix-shell -p moonlight-qt` so a version from 24.05 gives correct decorations.

### Notify maintainers

@azuwis @luc65r @zmitchell

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.05 (Uakari), 24.05.4469.6e99f2a27d60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339608
