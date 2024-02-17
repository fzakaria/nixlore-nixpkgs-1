From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pymc: broken oustide x86_64-linux
Date: Sat, 17 Feb 2024 15:23:01 +0000
Message-ID: <289555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289555
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Doesn't evaluate on hydra on any platforms other than x86_64-linux.
Ofborg tests fail non-deterministically(?) in https://github.com/NixOS/nixpkgs/pull/288766


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289555
