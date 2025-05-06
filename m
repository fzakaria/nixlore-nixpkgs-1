From: "Karol Chmist" <info+github@chmist.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove maintainer karolchmist
Date: Tue, 06 May 2025 13:47:54 +0000
Message-ID: <404644.patch.fa74c47f6102@nixpkgs.nixlore.dev>
In-Reply-To: <404644@nixpkgs.nixlore.dev>
References: <404644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404644/commits/fa74c47f610236ef64a77181a28c7bdd68262f9e
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                            | 6 ------
 pkgs/by-name/de/devilutionx/package.nix                    | 1 -
 pkgs/by-name/fh/fheroes2/package.nix                       | 2 +-
 pkgs/by-name/sm/smpq/package.nix                           | 1 -
 pkgs/by-name/st/stormlib/package.nix                       | 1 -
 pkgs/development/compilers/scala/bare.nix                  | 1 -
 pkgs/development/python-modules/sphinx-autoapi/default.nix | 2 +-
 7 files changed, 2 insertions(+), 12 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 559f59b5bf29..1d15ebd3cede 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12566,12 +12566,6 @@
     githubId = 34152449;
     name = "Karl Hallsby";
   };
-  karolchmist = {
-    email = "info+nix@chmist.com";
-    github = "karolchmist";
-    githubId = 1927188;
-    name = "karolchmist";
-  };
   kashw2 = {
     email = "supra4keanu@hotmail.com";
     github = "kashw2";
diff --git a/pkgs/by-name/de/devilutionx/package.nix b/pkgs/by-name/de/devilutionx/package.nix
index bf72f91e1285..a3f8d21ba257 100644
--- a/pkgs/by-name/de/devilutionx/package.nix
+++ b/pkgs/by-name/de/devilutionx/package.nix
@@ -101,7 +101,6 @@ stdenv.mkDerivation (finalAttrs: {
     longDescription = "In order to play this game a copy of diabdat.mpq is required. Place a copy of diabdat.mpq in ~/.local/share/diasurgical/devilution before executing the game.";
     license = lib.licenses.sustainableUse;
     maintainers = with lib.maintainers; [
-      karolchmist
       aanderse
     ];
     platforms = with lib.platforms; linux ++ windows;
diff --git a/pkgs/by-name/fh/fheroes2/package.nix b/pkgs/by-name/fh/fheroes2/package.nix
index e7f229193b2c..b7d9455064b4 100644
--- a/pkgs/by-name/fh/fheroes2/package.nix
+++ b/pkgs/by-name/fh/fheroes2/package.nix
@@ -87,7 +87,7 @@ stdenv.mkDerivation rec {
       On linux, the data can be placed in ~/.local/share/fheroes2 folder.
     '';
     license = licenses.gpl2Plus;
-    maintainers = [ maintainers.karolchmist ];
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/by-name/sm/smpq/package.nix b/pkgs/by-name/sm/smpq/package.nix
index e32f27e6fd63..817b2077d04b 100644
--- a/pkgs/by-name/sm/smpq/package.nix
+++ b/pkgs/by-name/sm/smpq/package.nix
@@ -32,7 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "smpq";
     maintainers = with lib.maintainers; [
       aanderse
-      karolchmist
     ];
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/st/stormlib/package.nix b/pkgs/by-name/st/stormlib/package.nix
index 55b1badd1c83..cf7f4d7ebcf2 100644
--- a/pkgs/by-name/st/stormlib/package.nix
+++ b/pkgs/by-name/st/stormlib/package.nix
@@ -56,7 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       aanderse
-      karolchmist
     ];
     platforms = lib.platforms.all;
     broken = stdenv.hostPlatform.isDarwin; # installation directory mismatch
diff --git a/pkgs/development/compilers/scala/bare.nix b/pkgs/development/compilers/scala/bare.nix
index d3e79fdde206..a8e74ed19767 100644
--- a/pkgs/development/compilers/scala/bare.nix
+++ b/pkgs/development/compilers/scala/bare.nix
@@ -43,7 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = platforms.all;
     mainProgram = "scala";
     maintainers = with maintainers; [
-      karolchmist
       virusdave
       kashw2
       natsukagami
diff --git a/pkgs/development/python-modules/sphinx-autoapi/default.nix b/pkgs/development/python-modules/sphinx-autoapi/default.nix
index a600c758f336..5baa2f0cd3a2 100644
--- a/pkgs/development/python-modules/sphinx-autoapi/default.nix
+++ b/pkgs/development/python-modules/sphinx-autoapi/default.nix
@@ -68,6 +68,6 @@ buildPythonPackage rec {
       import the project being documented.
     '';
     license = licenses.mit;
-    maintainers = with maintainers; [ karolchmist ];
+    maintainers = with maintainers; [ ];
   };
 }
