From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: j4-dmenu-desktop
Date: Tue, 16 Jan 2024 06:23:04 +0000
Message-ID: <281272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281272
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build nixpkgs#j4-dmenu-desktop`

### Build log

https://fars.ee/NvXW

### Additional context

The maintainer has no activity on GitHub since June 2020.

### Notify maintainers

@ericsagnes

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
~ > nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0-zen1, NixOS, 24.05 (Uakari), 24.05.20240113.9b19f5e`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281272
