From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unl0kr for ZFS encryption
Date: Thu, 13 Jun 2024 02:35:21 +0000
Message-ID: <319449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319449
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs` has a nifty feature that allows `unl0kr`, the raw framebuffer on screen keyboard, to work as a mechanism for unlocking LUKs. Unfortunately, this doesn't seem to work for ZFS-encrypted systems. Adding this feature would be a great addition and and bring ZFS closer to having first-class support on NixOS. 

@stuebinm

Edit: abiding the subsequent complaint, I'm logging here that `stuebinm` was pinged because they were on relevant lines in [unl0kr.nix](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/system/boot/unl0kr.nix).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319449
