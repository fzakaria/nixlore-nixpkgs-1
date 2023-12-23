From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Graphite Theme does not apply in XFCE environment
Date: Sat, 23 Dec 2023 17:53:53 +0000
Message-ID: <276349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276349
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm using flakes to deploy a configuration in NixOS consisting of XFCE as desktop environment and Graphite as theme.

The configuration can be found in https://github.com/Athena-OS/athena-nix

and the configuration can be deployed by:
```
sudo nixos-rebuild switch --flake 'github:Athena-OS/athena-nix#xfce'
```
The `xfce` configuration should install also Graphite Theme as specified [here](https://github.com/Athena-OS/athena-nix/blob/main/modules/themes/graphite/default.nix) but after the deployment, Graphite Theme is not applied.

### Steps To Reproduce
Steps to reproduce the behavior:
1. In NixOS, run `sudo nixos-rebuild switch --flake 'github:Athena-OS/athena-nix#xfce'`
2. Check on a GTK window if the theme is changed

### Expected behavior
Theme applied correctly.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@romildo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 24.05 (Uakari), 24.05.20231219.54aac08`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/276349
