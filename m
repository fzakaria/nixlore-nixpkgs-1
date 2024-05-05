From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tt-rss feedly theme is broken
Date: Sun, 05 May 2024 00:31:08 +0000
Message-ID: <309148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309148
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing and activating the tt-rss feedly theme causes tt-rss to become garbled (see image)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install + enable tt-rss
2. Set `themePackages = [ pkgs.tt-rss-theme-feedly ]`
3. Active theme in tt-rss preferences

### Expected behavior
The feedly theme should apply

### Screenshots
tt-rss homepage after using the theme:

![image](https://github.com/NixOS/nixpkgs/assets/13547699/31b5c716-e4ea-41d1-87a7-f24b7499aa18)

### Additional context
Add any other context about the problem here.

### Notify maintainers
@dasj

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.26, NixOS, 24.05 (Uakari), 24.05.20240410.1042fd8`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/r1g09wfd968168f6drdl7agfaf3msik4-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309148
