From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/47] haskell.packages.ghc9101: test pkgs that have been fixed on hydra
Date: Mon, 30 Dec 2024 12:10:55 +0000
Message-ID: <369373.patch.feaddcabd1b9@nixpkgs.nixlore.dev>
In-Reply-To: <369373@nixpkgs.nixlore.dev>
References: <369373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369373/commits/feaddcabd1b9704dfb97441a027e88702444722e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 45 ++++++++----------------------
 1 file changed, 11 insertions(+), 34 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 5c98e69ae83f..b44e3ed8ecc6 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -559,17 +559,12 @@ let
         compilerNames.ghc928
         compilerNames.ghc947
         compilerNames.ghc948
-        compilerNames.ghc9101
       ] released;
       Cabal_3_10_3_0 = released;
       Cabal_3_12_1_0 = released;
       Cabal_3_14_1_0 = released;
-      cabal2nix = lib.subtractLists [
-        compilerNames.ghc9101
-      ] released;
-      cabal2nix-unstable = lib.subtractLists [
-        compilerNames.ghc9101
-      ] released;
+      cabal2nix = released;
+      cabal2nix-unstable = released;
       funcmp = released;
       haskell-language-server = lib.subtractLists [
         # Support ceased as of 2.3.0.0
@@ -577,24 +572,17 @@ let
         # Support ceased as of 2.5.0.0
         compilerNames.ghc902
       ] released;
-      hoogle = lib.subtractLists [
-      ] released;
+      hoogle = released;
       hlint = lib.subtractLists [
         compilerNames.ghc902
         compilerNames.ghc9101
       ] released;
-      hpack = lib.subtractLists [
-        compilerNames.ghc9101
-      ] released;
+      hpack = released;
       hsdns = released;
       jailbreak-cabal = released;
-      language-nix = lib.subtractLists [
-        compilerNames.ghc9101
-      ] released;
+      language-nix = released;
       nix-paths = released;
-      titlecase = lib.subtractLists [
-        compilerNames.ghc9101
-      ] released;
+      titlecase = released;
       ghc-api-compat = [
         compilerNames.ghc8107
         compilerNames.ghc902
@@ -602,15 +590,9 @@ let
       ghc-bignum = [
         compilerNames.ghc8107
       ];
-      ghc-lib = lib.subtractLists [
-        compilerNames.ghc9101
-      ] released;
-      ghc-lib-parser = lib.subtractLists [
-        compilerNames.ghc9101
-      ] released;
-      ghc-lib-parser-ex = lib.subtractLists [
-        compilerNames.ghc9101
-      ] released;
+      ghc-lib = released;
+      ghc-lib-parser = released;
+      ghc-lib-parser-ex = released;
       ghc-source-gen = [
         # Feel free to remove these as they break,
         compilerNames.ghc8107
@@ -618,14 +600,9 @@ let
         compilerNames.ghc928
       ];
       ghc-tags = lib.subtractLists [
-        compilerNames.ghc9101
-      ] released;
-      hashable = lib.subtractLists [
-        compilerNames.ghc9101
-      ] released;
-      primitive = lib.subtractLists [
-        compilerNames.ghc9101
       ] released;
+      hashable = released;
+      primitive = released;
       weeder = lib.subtractLists [
         compilerNames.ghc9101
       ] released;
