From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: remove srid from maintainers
Date: Tue, 11 Feb 2025 22:29:59 +0000
Message-ID: <381299.patch.ceaff92431df@nixpkgs.nixlore.dev>
In-Reply-To: <381299@nixpkgs.nixlore.dev>
References: <381299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381299/commits/ceaff92431df2c90b74891bc3bf7f3f2294e13ae
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They've been [banned][] so the entries just contribute to noise in the
reports.

[banned]: https://github.com/NixOS/moderation/blob/a1c292a453a93fc5d22dcc4738514d6d636d0d74/moderation-log.md?plain=1#L87
---
 .../haskell-modules/configuration-hackage2nix/main.yaml        | 3 ---
 pkgs/development/haskell-modules/hackage-packages.nix          | 2 --
 2 files changed, 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index d03905b7daa2..440678a904e3 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -466,9 +466,6 @@ package-maintainers:
     - ttn-client
     - update-nix-fetchgit
     - zre
-  srid:
-    - ema
-    - emanote
   sternenseemann:
     # also maintain upstream package
     - cabal2nix
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 593a053fa082..bbb1281f1c05 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -99399,7 +99399,6 @@ self: {
        ];
        description = "Static site generator library with hot reload";
        license = lib.licenses.agpl3Only;
-       maintainers = [ lib.maintainers.srid ];
      }) {};
 
   "ema-extra" = callPackage
@@ -99718,7 +99717,6 @@ self: {
        license = lib.licenses.agpl3Only;
        badPlatforms = [ "x86_64-darwin" ];
        mainProgram = "emanote";
-       maintainers = [ lib.maintainers.srid ];
      }) {};
 
   "embed-config" = callPackage
