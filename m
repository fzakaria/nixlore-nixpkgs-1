From: "Jun Matsushita" <jun@iilab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/85] Update release-haskell.nix
Date: Tue, 03 Sep 2024 15:12:23 +0000
Message-ID: <339272.patch.5fd2fd5dbaa5@nixpkgs.nixlore.dev>
In-Reply-To: <339272@nixpkgs.nixlore.dev>
References: <339272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339272/commits/5fd2fd5dbaa5915d49f2cad218f139f2a143ab30
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc9101 is fully supported since haskell-language-server-2.9.0.0 https://github.com/haskell/haskell-language-server/pull/4319/files#diff-79cf716c1820425aff19ccc293f5526d96964620e8686a6da542d9c416474b7b

Also ties loose end from https://github.com/NixOS/nixpkgs/pull/337720#issuecomment-2312726359
---
 pkgs/top-level/release-haskell.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 88518f6b1d2e..79d9c35e62c4 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -575,8 +575,6 @@ let
         compilerNames.ghc8107
         # Support ceased as of 2.5.0.0
         compilerNames.ghc902
-        # No support yet (2024-05-12)
-        compilerNames.ghc9101
       ] released;
       hoogle = lib.subtractLists [
       ] released;
