From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/49] haskellPackages.numbered-semigroups: remove jailbreak
Date: Tue, 11 Feb 2025 20:14:05 +0000
Message-ID: <381264.patch.01c8dfcd63b1@nixpkgs.nixlore.dev>
In-Reply-To: <381264@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264/commits/01c8dfcd63b1b421b04aa12951828e19a5894680
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works!
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7c1926698e0f..fe5e16d851b5 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2567,9 +2567,6 @@ self: super: {
   # Test suite doesn't compile anymore
   twitter-types = dontCheck super.twitter-types;
 
-  # base <4.14
-  numbered-semigroups = doJailbreak super.numbered-semigroups;
-
   # Tests open file "data/test_vectors_aserti3-2d_run01.txt" but it doesn't exist
   haskoin-core = dontCheck super.haskoin-core;
 
