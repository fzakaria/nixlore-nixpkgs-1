From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jetbrains Pycharm Community version mismatch
Date: Wed, 17 Apr 2024 09:24:15 +0000
Message-ID: <304755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304755
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Package `jetbrains.pycharm-community` claims to be version 2024.1, but actually is 2023.3 in branches master and nixos-unstable (other branches not checked)

### Steps To Reproduce
Steps to reproduce the behavior:
1.  just run the package's binary, for example with 
    - `nix run nixpkgs/nixos-unstable#jetbrains.pycharm-community`
    - `nix run nixpkgs/master#jetbrains.pycharm-community`

### Expected behavior
expecting 2024.1 version of pycharm community to run, but actually 2023.3 version starts

### Notify maintainers

@GenericNerdyUsername 
@tymscar 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.84, NixOS, 23.11 (Tapir), 23.11.20240405.72da83d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/8mk40j3mfrvndrnh89azngcgdgr1fidi-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304755
