From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/48] Use latest `th-abstraction-0.6.0.0` for GHC 9.8.1, which entails `free-5.2`
Date: Tue, 12 Dec 2023 04:42:18 +0000
Message-ID: <273710.patch.bb4813283926@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/bb48132839260fe40d900ccf6f481c369079af31
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use latest `th-abstraction-0.6.0.0`, the only version compatible with GHC 9.8.1's `template-haskell`; use latest `free-5.2`, the only version compatible with `th-abstraction-0.6.0.0`.
---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 507abf3ba2c8..aca848dfdea5 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -50,6 +50,7 @@ self: super: {
   xhtml = null;
 
   alex = super.alex_3_4_0_1;
+  free = super.free_5_2;
   # ghc-lib 9.8.1.20231121 required for Cabal to build: https://github.com/digital-asset/ghc-lib/issues/495
   ghc-lib = super.ghc-lib_9_8_1_20231121;
   ghc-lib-parser = super.ghc-lib-parser_9_8_1_20231121;
@@ -61,6 +62,7 @@ self: super: {
   hspec-meta = super.hspec-meta_2_11_7;
   some = super.some_1_0_6;
   tagged = super.tagged_0_8_8;
+  th-abstraction = super.th-abstraction_0_6_0_0;
 
   # https://github.com/obsidiansystems/commutative-semigroups/issues/13
   commutative-semigroups = doJailbreak super.commutative-semigroups;
