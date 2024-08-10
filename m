From: "Buttars" <Buttars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: taskwarrior3
Date: Sat, 10 Aug 2024 21:29:29 +0000
Message-ID: <333777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333777
X-GitHub-Login: Buttars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix-shell -p taskwarrior3

### Build log
https://gist.github.com/Buttars/b524dadd042c4ea1a81c2c61a7b2773b

### Additional context

### Notify maintainers

@marcweber @oxalica @mlaradji

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[~cf/nix-config]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.35, NixOS, 24.11 (Vicuna), 24.11.20240804.cb9a96f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/4cpakzyvfw1rmm9v5i3387x6jd2h1v86-source`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333777
