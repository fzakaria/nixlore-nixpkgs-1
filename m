From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] haskell.packages.ghc910.ghc-lib: 9.10.2.20250503 -> 9.10.2.20250515
Date: Sun, 01 Jun 2025 21:38:09 +0000
Message-ID: <413046.patch.5d69a7eb2866@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046/commits/5d69a7eb2866b6464b178c365c8b81222a5ff7b9
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes eval.
---
 pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index dcfa3b8859c0..fea2dbd8026b 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -68,8 +68,8 @@ self: super: {
   extensions = doJailbreak (doDistribute self.extensions_0_1_0_2);
   fourmolu = doDistribute self.fourmolu_0_16_0_0;
   # https://github.com/digital-asset/ghc-lib/issues/600
-  ghc-lib = doDistribute (doJailbreak self.ghc-lib_9_10_2_20250503);
-  ghc-lib-parser = doDistribute (doJailbreak self.ghc-lib-parser_9_10_2_20250503);
+  ghc-lib = doDistribute (doJailbreak self.ghc-lib_9_10_2_20250515);
+  ghc-lib-parser = doDistribute (doJailbreak self.ghc-lib-parser_9_10_2_20250515);
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_10_0_0;
   htree = doDistribute self.htree_0_2_0_0;
   ormolu = doDistribute self.ormolu_0_7_7_0;
