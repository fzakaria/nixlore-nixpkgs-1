From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Second monitor stops working after nvidia update
Date: Wed, 03 Jul 2024 08:02:18 +0000
Message-ID: <324252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324252
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Updating from previous nixos-unstable to current, my second monitor doesn't get a signal from DVI.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build with latest nixos-unstable (00d80d13810dbfea8ab4ed1009b09100cca86ba8) on nvidia gpu system with multiple monitors and an x11 DE/WM
2. Watch second monitor not getting a signal

### Expected behavior
Second monitor works

### Additional context
Bisected: 10ed11d6856a7b67b9b2cef5e52af5c7de34b93f is the first bad commit
- #322963

Possibly related issue:
- #323886

### Notify maintainers

@abbradar @NickCao @Kiskae

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.6-zen1, NixOS, 24.11 (Vicuna), 24.11.20240628.10ed11d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324252
