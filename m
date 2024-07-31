From: "Danilo Pedraza" <cpedraza@unal.edu.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] picat: 3.6 -> 3.6#8 - fix a typo and remove whitespace
Date: Wed, 31 Jul 2024 14:22:35 +0000
Message-ID: <331306.patch.9bd006b18ed1@nixpkgs.nixlore.dev>
In-Reply-To: <331306@nixpkgs.nixlore.dev>
References: <331306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331306/commits/9bd006b18ed1c748e98c92f475335a04c1eb9a45
X-GitHub-Login: joscha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/picat/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/picat/default.nix b/pkgs/development/compilers/picat/default.nix
index a723e314b3ca..04c80884670d 100644
--- a/pkgs/development/compilers/picat/default.nix
+++ b/pkgs/development/compilers/picat/default.nix
@@ -11,11 +11,11 @@ let
 in
 stdenv.mkDerivation {
   pname = "picat";
-  version = "3.6";
+  version = "3.6#8";
 
   src = fetchurl {
-    url = "http://picat-lang.org/download/picat36_src.tar.gz";
-    hash = "sha256-DjP1cjKxRLxMjiHmYX42+kaG5//09IrPIc1O75gLA6k=";
+    url = "http://picat-lang.org/download/picat368_src.tar.gz";
+    hash = "sha256-eJxF5atvJq3fhFltcQCGTP/sgUmfsfCohUgm3x2U1n0=";
   };
 
   buildInputs = [ zlib ];
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
   '';
 
   meta = with lib; {
-    description = "Logic-based programming langage";
+    description = "Logic-based programming language";
     mainProgram = "picat";
     homepage    = "http://picat-lang.org/";
     license     = licenses.mpl20;
@@ -51,4 +51,3 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [ earldouglas thoughtpolice ];
   };
 }
-
