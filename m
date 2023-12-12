From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/48] Need `rerebase` to go with latest `rebase`
Date: Tue, 12 Dec 2023 04:42:46 +0000
Message-ID: <273710.patch.cba18959a3ca@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/cba18959a3ca8663947d9ed6991b362674350156
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index e29cc95d409a..b4d9a78c49b9 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -70,6 +70,7 @@ self: super: {
   megaparsec-tests = super.megaparsec-tests_9_6_1;
   ormolu = super.ormolu_0_7_3_0;
   rebase = super.rebase_1_20_1_1;
+  rerebase = super.rerebase_1_20_1_1;
   semigroupoids = super.semigroupoids_6_0_0_1;
   singleton-bool = super.singleton-bool_0_1_7;
   some = super.some_1_0_6;
