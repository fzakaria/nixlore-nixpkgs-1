From: "mlncn" <mlncn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDENetwork-Filesharing does not work as expected, share tab added but never loads
Date: Sun, 10 Nov 2024 15:49:41 +0000
Message-ID: <355008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355008
X-GitHub-Login: mlncn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After installing KDE Network Filesharing, the share tab of folder properties in Dolphin shows a spinning gear … forever.

### Steps To Reproduce

1. Add `kdePackages.kdenetwork-filesharing` in `environment.systemPackages = with pkgs; [` and `nixos-rebuild switch`
2. Open Dolphin and right-click a folder to choose "Properties"
3. Press the Share tab

### Expected behavior

Folder sharing across networks works out of the box in KDE's default Dolphin file manager ***or*** there are clear instructions on how to enable it.

### Screenshots

![Screenshot_20241110_103125](https://github.com/user-attachments/assets/629d3f16-fa00-46f2-b665-c08c5c981e9b)

### Additional context

Fresh NixOS with Plasma install on a Framework 16 (AMD).  Not a VM.

Newbie first time doing anything with Nix.  Foolish, i know, but going pretty well so far.

### Notify maintainers

@K900 

### Metadata

`nix-shell -p nix-info --run "nix-info -m"`
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.05 (Uakari), 24.05.6122.080166c15633`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355008
