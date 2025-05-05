From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/54] haskell.packages.ghc910.ghc-lib: 9.10.1.20250103 -> 9.10.2.20250503
Date: Mon, 05 May 2025 12:40:50 +0000
Message-ID: <404362.patch.98965d96a32d@nixpkgs.nixlore.dev>
In-Reply-To: <404362@nixpkgs.nixlore.dev>
References: <404362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404362/commits/98965d96a32d6abc7c9acb545d005e398ffcbe46
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix eval
---
 pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index bbad448ed86b..0c7ec2f79ec0 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -67,7 +67,7 @@ self: super: {
   # 2025-04-09: jailbreak to allow hedgehog >= 1.5, hspec-hedgehog >=0.2
   extensions = doJailbreak (doDistribute self.extensions_0_1_0_2);
   fourmolu = doDistribute self.fourmolu_0_16_0_0;
-  ghc-lib = doDistribute self.ghc-lib_9_10_1_20250103;
+  ghc-lib = doDistribute self.ghc-lib_9_10_2_20250503;
   ghc-lib-parser = doDistribute self.ghc-lib-parser_9_10_2_20250503;
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_10_0_0;
   htree = doDistribute self.htree_0_2_0_0;
