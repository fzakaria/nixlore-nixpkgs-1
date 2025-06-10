From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] treewide: remove primeos from maintainers
Date: Tue, 10 Jun 2025 14:06:34 +0000
Message-ID: <415587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415587
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes primeos from all nixos modules and packages maintainer entries. Having an inactive maintainer entry there is misleading and paints a false picture that the package/module is still being maintained. This leads to scenarios like https://github.com/NixOS/nixpkgs/issues/412462, https://github.com/NixOS/nixpkgs/issues/372789, https://github.com/NixOS/nixpkgs/issues/415345 that end up being unaddressed.
Package maintainers are expected to address bug reports and perform maintainence which hasn't been taken up by him for long.

In addition, I would also like @NixOS/commit-bit-delegation team to invoke [RFC 55](https://github.com/NixOS/rfcs/blob/master/rfcs/0055-retired-committers.md#detailed-design) (https://github.com/NixOS/nixpkgs/issues/88867) to remove @primeos's commit access as they haven't commited to Nixpkgs for more than a year, except https://github.com/NixOS/nixpkgs/commit/10cbea290552f490a610454a14754b55eadacbcb, which removed him from maintainers of few modules.

This, by no means, is belittling @primeos's contributions over the past few years (back when he was still active). He is free to request his commit bit back and restore maintainership once he becomes active again.

His entry in `maintainers-list.nix` hasn't been removed yet, that can be done if desired.

His commit history on nixpkgs for reference: https://github.com/NixOS/nixpkgs/commits?author=primeos

CC https://github.com/NixOS/nixpkgs-committers/issues/50
CC https://github.com/NixOS/nixpkgs/issues/88867

---
GitHub: https://github.com/NixOS/nixpkgs/pull/415587
base-commit: d1a266e08fb961946d8924621824ff48fd5e8417
