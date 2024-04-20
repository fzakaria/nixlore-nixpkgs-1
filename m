From: "risingpresage" <risingpresage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix Commands Segfault when Updating Nixpkgs Input in a Flake.
Date: Sat, 20 Apr 2024 22:20:59 +0000
Message-ID: <305640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305640
X-GitHub-Login: risingpresage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

All nix related commands segfault (nix eval, nix-shell, nixos-rebuild, etc) 

**Steps To Reproduce**

Step 1: Run `nixos-rebuild build-vm --flake github:DrMkdaddy/NixOS-Config#nixos`

Step 2: Sign in with the user `noor` there should not be a password. You should be immediately signed in. 

Step 3: Run any Nix command. 

**Expected behavior**

The nix command to resolve as expected (nix-shell -p package to spawn a shell with that package.) 

**nix-env (Nix) 2.18.1**

**Additional context**

Coredump is attached. 
[core.nix.1000.c108b661b37f42dba732b9220ba41c57.11861.1713651007000000.zst.gz](https://github.com/NixOS/nixpkgs/files/15049910/core.nix.1000.c108b661b37f42dba732b9220ba41c57.11861.1713651007000000.zst.gz) (I had to gunzip it.) 

The only working revision of Nixpkgs I know of is rev `12303c652b881435065a98729eb7278313041e49`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305640
