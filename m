From: "importantblimp" <importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mindustry appears under Lost & Found category
Date: Wed, 08 May 2024 23:37:03 +0000
Message-ID: <310229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310229
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Mindustry is placed under `Lost & Found` in the KDE application launcher.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install KDE
2. Install mindustry

### Expected behavior
Mindustry should be under the `Games` category.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/20533356/ea7d627f-5c00-4a6b-8f70-8c91bf7d20fa)

### Notify maintainers
@chkno @fgaz @thekostins

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.86, NixOS, 23.11 (Tapir), 23.11.20240417.e402c3e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310229
