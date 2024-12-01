From: "vincent-thomas" <vincent-thomas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: firefox
Date: Sun, 01 Dec 2024 16:24:08 +0000
Message-ID: <360797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360797
X-GitHub-Login: vincent-thomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *firefox*

## Build log

Build Log
```
17:17:56 vt-pc :: vtos λ sudo nixos-rebuild switch --flake .
warning: Git tree '/home/vt/vtos' is dirty
building the system configuration...
warning: Git tree '/home/vt/vtos' is dirty
Error: missing required environment variable $PRE_SWITCH_CHECK

Caused by:
    environment variable not found
warning: error(s) occurred while switching to the new configuration
```
## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.62, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source`
## Notify maintainers

@lovesegfault

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360797
