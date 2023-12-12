From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/48] Use latest `megaparsec-9.6.1` for GHC 9.8
Date: Tue, 12 Dec 2023 04:42:41 +0000
Message-ID: <273710.patch.4681f0783020@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/4681f0783020d1409473b03c515faaf3ecd17293
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 8913cde0adaf..085d14e76ee0 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -64,6 +64,8 @@ self: super: {
   hspec-discover = super.hspec-discover_2_11_7;
   hspec-hedgehog = super.hspec-hedgehog_0_1_1_0;
   hspec-meta = super.hspec-meta_2_11_7;
+  megaparsec = super.megaparsec_9_6_1;
+  megaparsec-tests = super.megaparsec-tests_9_6_1;
   ormolu = super.ormolu_0_7_3_0;
   rebase = super.rebase_1_20_1_1;
   semigroupoids = super.semigroupoids_6_0_0_1;
