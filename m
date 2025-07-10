From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/87] haskell.packages.ghc912.doctest: 0.24.0 -> 0.24.2
Date: Thu, 10 Jul 2025 21:34:29 +0000
Message-ID: <424162.patch.24648489c3d9@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162/commits/24648489c3d9932d452a31c5f6ee6a23098c852f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes eval after hackage update.
---
 pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 440fdacb8082..af951064bf1e 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -78,7 +78,7 @@ with haskellLib;
   tagged = doDistribute self.tagged_0_8_9;
   time-compat = doDistribute self.time-compat_1_9_8;
   extensions = doDistribute self.extensions_0_1_0_3;
-  doctest = doDistribute self.doctest_0_24_0;
+  doctest = doDistribute self.doctest_0_24_2;
   ghc-syntax-highlighter = doDistribute self.ghc-syntax-highlighter_0_0_13_0;
   ghc-lib = doDistribute self.ghc-lib_9_12_2_20250421;
   ghc-exactprint = doDistribute self.ghc-exactprint_1_12_0_0;
