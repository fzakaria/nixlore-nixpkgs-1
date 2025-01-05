From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] haskellPackages: unbreak packages
Date: Sun, 05 Jan 2025 01:30:06 +0000
Message-ID: <371032.patch.aa2954498a28@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/aa2954498a284410d5e72984e24d3cf79ae3a24c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They all build fine.

Generated with unbreak.nu.
---
 .../configuration-hackage2nix/broken.yaml     | 329 ---------
 .../haskell-modules/hackage-packages.nix      | 663 ------------------
 2 files changed, 992 deletions(-)

[nixlore: this patch is 279427 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/aa2954498a284410d5e72984e24d3cf79ae3a24c.patch
