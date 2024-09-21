From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gamemode scripts are not merged
Date: Sat, 21 Sep 2024 20:44:28 +0000
Message-ID: <343575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343575
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The custom start and end scripts for Gamemode are not merged.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `programs.gamemode.settings.custom.start` (or `.end`) multiple times (in different files).

### Expected behavior
They should be merged with newlines.

### Notify maintainers
@kira-bruneau 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.10-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240919.c04d565`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.6`
 - nixpkgs: `/nix/store/hiasfhl8f5yy88hcfbr3s8s4bm63wsjw-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343575
