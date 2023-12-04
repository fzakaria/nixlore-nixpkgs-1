From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/96] haskell.packages.ghc98.haskell-language-server: Enable job
Date: Mon, 04 Dec 2023 18:05:55 +0000
Message-ID: <272097.patch.7ac0108ffa94@nixpkgs.nixlore.dev>
In-Reply-To: <272097@nixpkgs.nixlore.dev>
References: <272097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272097/commits/7ac0108ffa944bf9e6ddbb20c5b7929ba0df2baa
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index f1b5645e52b6..b40a39ac8640 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -497,9 +497,7 @@ let
       funcmp = released;
       haskell-language-server = lib.subtractLists [
         # Support ceased as of 2.3.0.0
-        compilerNames.ghc8107
-        # Not yet supported
-        compilerNames.ghc981
+        compilerNames.ghc810
       ] released;
       hoogle = lib.subtractLists [
         compilerNames.ghc962
