From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cling: resource directory /nix/lib/clang/13.0.1 not found!
Date: Fri, 30 Aug 2024 10:13:50 +0000
Message-ID: <338372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338372
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cling is unable to find some files for tab completion due to incorrect clang path resolution

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open cling
2. Press <TAB> two times

### Expected behavior
Tab completion should work

### Screenshots
https://github.com/user-attachments/assets/30682d83-fdbf-48fc-9c73-07d4c74ba0a6

### Additional context
Add any other context about the problem here.

### Notify maintainers

@thomasjm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
user@NixOS ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.10.6-orbstack-00249-g92ad2848917c, NixOS, 24.11 (Vicuna), 24.11pre664135.5e0ca22929f3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338372
