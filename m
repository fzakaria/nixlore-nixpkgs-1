From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/54] haskell.packages.ghc912.ghc-lib: 9.12.2.20250320 -> 9.12.2.20250421
Date: Mon, 05 May 2025 12:40:51 +0000
Message-ID: <404362.patch.f2a8f8308f42@nixpkgs.nixlore.dev>
In-Reply-To: <404362@nixpkgs.nixlore.dev>
References: <404362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404362/commits/f2a8f8308f42769aaa6a30ef2cd8c8ca71da4201
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix eval
---
 pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index dc74958f0e40..19dcf50b5bf3 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -88,7 +88,7 @@ with haskellLib;
   extensions = doDistribute self.extensions_0_1_0_3;
   doctest = doDistribute self.doctest_0_24_0;
   ghc-syntax-highlighter = doDistribute self.ghc-syntax-highlighter_0_0_13_0;
-  ghc-lib = doDistribute self.ghc-lib_9_12_2_20250320;
+  ghc-lib = doDistribute self.ghc-lib_9_12_2_20250421;
   ghc-exactprint = doDistribute self.ghc-exactprint_1_12_0_0;
   ghc-lib-parser = doDistribute self.ghc-lib-parser_9_12_2_20250421;
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_12_0_0;
