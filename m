From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/28] haskellPackages: regenerate package set
Date: Mon, 10 Feb 2025 22:10:05 +0000
Message-ID: <381006.patch.24c6c6dbcd9f@nixpkgs.nixlore.dev>
In-Reply-To: <381006@nixpkgs.nixlore.dev>
References: <381006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381006/commits/24c6c6dbcd9fd86a6ee915bd21b05ec2b1bcd301
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 pkgs/development/haskell-modules/hackage-packages.nix     | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 85b3e0629c5a..494176d595d3 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2778,7 +2778,7 @@ self: super: {
       # Matching dependencies for hasql < 1.6.x
       hasql-dynamic-statements = dontCheck super.hasql-dynamic-statements_0_3_1_5;
       hasql-implicits = dontCheck super.hasql-implicits_0_1_1_3;
-      hasql-notifications = dontCheck super.hasql-notifications_0_2_2_0;
+      hasql-notifications = dontCheck super.hasql-notifications_0_2_2_2;
       hasql-pool = dontCheck super.hasql-pool_1_0_1;
       hasql-transaction = dontCheck super.hasql-transaction_1_1_0_1;
     })) [
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 22fd188e95c8..f635588b9074 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -144767,14 +144767,14 @@ self: {
        license = lib.licenses.bsd3;
      }) {};
 
-  "hasql-notifications_0_2_2_0" = callPackage
+  "hasql-notifications_0_2_2_2" = callPackage
     ({ mkDerivation, base, bytestring, hasql, hasql-pool, hspec
      , postgresql-libpq, QuickCheck, text
      }:
      mkDerivation {
        pname = "hasql-notifications";
-       version = "0.2.2.0";
-       sha256 = "060fz6mwnb7q68v8aah455wmzfgk03a7bnr57zq5dm4wfm8cycaz";
+       version = "0.2.2.2";
+       sha256 = "1978z8wxx91dp36gqymr8ncl7yvnmy3l2fm1b2v46llhn339zrfv";
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
