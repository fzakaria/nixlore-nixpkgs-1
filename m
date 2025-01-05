From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] haskell.packages.ghc912: add missing core packages
Date: Sun, 05 Jan 2025 01:30:55 +0000
Message-ID: <371032.patch.00ce341f8a6c@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/00ce341f8a6c88f182014f49c3368f2607348998
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 3b6bfe0f5ef6..ebc4f7a40491 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -37,6 +37,7 @@ with haskellLib;
   deepseq = null;
   directory = null;
   exceptions = null;
+  file-io = null;
   filepath = null;
   ghc-bignum = null;
   ghc-boot = null;
@@ -49,6 +50,8 @@ with haskellLib;
   ghc-prim = null;
   ghc-toolchain = null;
   ghci = null;
+  haddock-api = null;
+  haddock-library = null;
   haskeline = null;
   hpc = null;
   integer-gmp = null;
