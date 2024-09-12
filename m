From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gdm.passthru.tests.profile
Date: Thu, 12 Sep 2024 05:07:24 +0000
Message-ID: <341300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341300
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `gdm.passthru.tests.profile`

### Build log

```
cat: /nix/store/i5bjyw7mgwl1938qnchskkhvg91cyxx3-gdm-46.2/share/dconf/profile/gdm: No such file or directory
GDM dconf profile changed, please update gdm.nix
```

### Additional context

Fails since at least #316402: https://github.com/NixOS/nixpkgs/runs/25684085838

### Notify maintainers

`teams.gnome.members`:
@bobby285271
@hedning
@jtojnar
@dasj19

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.45, NixOS, 24.05 (Uakari), 24.05.3884.4a92571f9207`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0`
 - channels(bt1cn): `"unstable"`
 - channels(root): `"nixos-24.05, unstable"`
 - nixpkgs: `/home/puna/Development/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341300
