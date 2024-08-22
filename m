From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking issue] `buildFHSEnv`-based derivations in nixpkgs often omit `version`
Date: Thu, 22 Aug 2024 16:56:35 +0000
Message-ID: <336576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336576
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A **lot** of `buildFHSnv`-based derivations in nixpkgs omit `version`. This is incorrect in almost all cases.

### Examples

https://github.com/NixOS/nixpkgs/blob/b9d225182c390ca02b1a0d068a7f12c1c838d538/pkgs/by-name/en/envision/package.nix
https://github.com/NixOS/nixpkgs/blob/b9d225182c390ca02b1a0d068a7f12c1c838d538/pkgs/applications/misc/bottles/default.nix
https://github.com/NixOS/nixpkgs/blob/b9d225182c390ca02b1a0d068a7f12c1c838d538/pkgs/applications/misc/lutris/fhsenv.nix
https://github.com/NixOS/nixpkgs/blob/2d7db58c2fddcf05871e426318941146496e8992/pkgs/applications/graphics/unigine-superposition/default.nix
https://github.com/NixOS/nixpkgs/blob/2d7db58c2fddcf05871e426318941146496e8992/pkgs/applications/graphics/unigine-superposition/default.nix
https://github.com/NixOS/nixpkgs/blob/2d7db58c2fddcf05871e426318941146496e8992/pkgs/applications/misc/sidequest/default.nix

There are many more, this was just a cursory search through the first few pages of `git grep buildFHSEnv`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336576
