From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/48] Use latest `singleton-bool` for GHC 9.8.1
Date: Tue, 12 Dec 2023 04:42:26 +0000
Message-ID: <273710.patch.6c2f8c1df801@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/6c2f8c1df801d746ac9bec716be964c5d7e4713b
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index bea6fd6c12e7..e0a0b7858395 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -65,6 +65,7 @@ self: super: {
   ormolu = super.ormolu_0_7_3_0;
   rebase = super.rebase_1_20_1_1;
   semigroupoids = super.semigroupoids_6_0_0_1;
+  singleton-bool = super.singleton-bool._0_1_7;
   some = super.some_1_0_6;
   tagged = super.tagged_0_8_8;
   th-abstraction = super.th-abstraction_0_6_0_0;
