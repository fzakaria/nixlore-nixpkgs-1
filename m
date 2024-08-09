From: "saygo-png" <saygo-png@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild switch --flake` fails silently without path
Date: Fri, 09 Aug 2024 13:20:30 +0000
Message-ID: <333979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333979
X-GitHub-Login: saygo-png
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`nixos-rebuild switch --flake` fails silently, despite the `--flake` flag needing a path to work properly.

**Steps To Reproduce**
1. run `nixos-rebuild switch --flake`

**Expected behavior**
It should provide an error message about --flake needing a path to work
This can be seen in coreutils with `cp`, where `cp foobar.txt --target-directory` gives an error, because `--target-directory` needs a path, and in many other CLI programs

**`nix-env --version` output**
nix-env (Nix) 2.18.5

Add :+1: to [issues you find important](https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333979
