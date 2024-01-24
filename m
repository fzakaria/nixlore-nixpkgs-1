From: "HacknBashe" <HacknBashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Thunar missing dependency
Date: Wed, 24 Jan 2024 14:50:34 +0000
Message-ID: <283516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283516
X-GitHub-Login: HacknBashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Thunar is missing the required dependency xfconf which leave it with missing functionality.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install thunar with nix
2. You can't save or apply any settings

### Expected behavior
I should be able to save preferences by only installing Thunar

### Additional context
https://gitlab.xfce.org/xfce/thunar/-/issues/1285#note_84041

### Notify maintainers

@bobby285271 @romildo @muscaln 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.73, NixOS, 24.05 (Uakari), 24.05.20240117.842d9d8`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/283516
