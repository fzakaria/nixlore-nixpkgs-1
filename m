From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/48] Fix typo
Date: Tue, 12 Dec 2023 04:42:44 +0000
Message-ID: <273710.patch.9376b206c86a@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/9376b206c86a80e42a728b57ba8bc31393b22ec2
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 780f4adc1620..fbef2c616564 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -58,7 +58,7 @@ self: super: {
   # ghc-lib 9.8.1.20231121 required for Cabal to build: https://github.com/digital-asset/ghc-lib/issues/495
   ghc-lib = super.ghc-lib_9_8_1_20231121;
   ghc-lib-parser = super.ghc-lib-parser_9_8_1_20231121;
-  ghc-lib-parser-ex = ghc-lib-parser-ex_9_8_0_0;
+  ghc-lib-parser-ex = super.ghc-lib-parser-ex_9_8_0_0;
   github = super.github_0_29;
   hedgehog = super.hedgehog_1_4;
   hspec = super.hspec_2_11_7;
