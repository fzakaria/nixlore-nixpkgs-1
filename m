From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] haskellPackages.cabal-gild: Fix eval
Date: Sun, 23 Jun 2024 11:48:28 +0000
Message-ID: <321948.patch.196acc5f76fe@nixpkgs.nixlore.dev>
In-Reply-To: <321948@nixpkgs.nixlore.dev>
References: <321948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321948/commits/196acc5f76fe5e3ac21a35f32bc1945c09064e9e
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 97d71a4ec3d1..743accb77f31 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3122,7 +3122,7 @@ self: super: {
 
   cabal-gild = super.cabal-gild.overrideScope (self: super: {
     tasty = super.tasty_1_5_1;
-    tasty-quickcheck = super.tasty-quickcheck_0_10_3;
+    tasty-quickcheck = super.tasty-quickcheck_0_11;
   });
 
   # Fixes build on some platforms: https://github.com/obsidiansystems/commutative-semigroups/pull/18
