From: "codingcoffee" <codingcoffee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gotenberg doesn't utilize extraArgs
Date: Sun, 08 Sep 2024 05:58:41 +0000
Message-ID: <340447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340447
X-GitHub-Login: codingcoffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm trying to enable the gotenberg service, and I realized https://github.com/NixOS/nixpkgs/blob/574d1eac1c200690e27b8eb4e24887f8df7ac27c/nixos/modules/services/misc/gotenberg.nix#L180 is missing the usage of `extraArgs` param.

The fix is to potentially add another line similar to https://github.com/NixOS/nixpkgs/blob/574d1eac1c200690e27b8eb4e24887f8df7ac27c/nixos/modules/services/misc/gotenberg.nix#L26 which utilizes the `extraArgs` param

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340447
