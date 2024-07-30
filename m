From: "Danilo Pedraza" <cpedraza@unal.edu.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picat: 3.6 -> 3.6#8 - fix a typo and remove whitespace
Date: Tue, 30 Jul 2024 15:06:46 +0000
Message-ID: <331097.patch.69596ef0ecfb@nixpkgs.nixlore.dev>
In-Reply-To: <331097@nixpkgs.nixlore.dev>
References: <331097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331097/commits/69596ef0ecfb194d5bf4bd10e37f22cea1ef1aec
X-GitHub-Login: danilopedraza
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
