From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cantata: 2.5.0 -> 3.3.1
Date: Thu, 06 Mar 2025 20:37:48 +0000
Message-ID: <387720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387720
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Original developer archived the repo a few years ago: https://github.com/CDrummond/cantata

Switched to an updated Qt6 fork: https://github.com/nullobsi/cantata

Added taglib 2 instead of replacing taglib 1 since it's not backwards compatible.

Also enabled libvlc for playback over http since I've never managed to get http playback working without it.

## Notes:

Reattempting: https://github.com/NixOS/nixpkgs/pull/317834

Closing: https://github.com/NixOS/nixpkgs/issues/315695

Wondering what happened: https://github.com/NixOS/nixpkgs/pull/373837

Pretending like I didn't just notice: https://github.com/NixOS/nixpkgs/pull/357341

( @FlyingWombat sorry :D )

- Built on platform(s)
  - [x] x86_64-linux
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/387720
base-commit: e61241410daaede3e0176409425bfe20189dbefc
