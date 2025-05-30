From: "Peter Becich" <peterbecich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regenerate-hackage-packages
Date: Fri, 30 May 2025 23:40:38 +0000
Message-ID: <412513.patch.54d9fc7901a5@nixpkgs.nixlore.dev>
In-Reply-To: <412513@nixpkgs.nixlore.dev>
References: <412513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412513/commits/54d9fc7901a56269ee7a129ca55c76001894a636
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the result of:
```
./maintainers/scripts/haskell/regenerate-hackage-packages.sh
```
---
 pkgs/development/haskell-modules/hackage-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 32a135ebd8bf..47b192c51be2 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -692780,7 +692780,6 @@ self: {
       description = "Unleash feature toggle client";
       license = lib.licenses.mit;
       mainProgram = "example";
-      maintainers = [ lib.maintainers.evenbrenden ];
     }
   ) { };
 
@@ -692827,7 +692826,6 @@ self: {
       ];
       description = "Unleash feature toggle client core";
       license = lib.licenses.mit;
-      maintainers = [ lib.maintainers.evenbrenden ];
     }
   ) { };
 
