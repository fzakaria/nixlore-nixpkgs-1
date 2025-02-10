From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/28] haskellPackages.brick: enable test
Date: Mon, 10 Feb 2025 22:10:09 +0000
Message-ID: <381006.patch.8a335a825156@nixpkgs.nixlore.dev>
In-Reply-To: <381006@nixpkgs.nixlore.dev>
References: <381006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381006/commits/8a335a8251566de0a1d60162d156f5e23011103a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue is resolved.
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7d69a325d1a5..28f1d7993637 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -309,10 +309,6 @@ self: super: {
 
   ghc-debug-client = doJailbreak super.ghc-debug-client;
 
-  # Test failure.  Tests also disabled in Stackage:
-  # https://github.com/jtdaugherty/brick/issues/499
-  brick = dontCheck super.brick;
-
   # Needs older QuickCheck version
   attoparsec-varword = dontCheck super.attoparsec-varword;
 
