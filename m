From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages: unbreak packages
Date: Sat, 15 Feb 2025 11:51:55 +0000
Message-ID: <382295.patch.357928ed5d9c@nixpkgs.nixlore.dev>
In-Reply-To: <382295@nixpkgs.nixlore.dev>
References: <382295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382295/commits/357928ed5d9c010d6b9450e0056da77929606c22
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They all build fine.

Generated with unbreak.nu.
---
 .../configuration-hackage2nix/broken.yaml     | 329 ---------
 .../haskell-modules/hackage-packages.nix      | 662 ------------------
 2 files changed, 991 deletions(-)

[nixlore: this patch is 279059 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/357928ed5d9c010d6b9450e0056da77929606c22.patch
