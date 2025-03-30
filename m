From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docfd: 8.0.3 -> 10.1.3 https://github.com/darrenldl/docfd/releases/tag/10.1.3
Date: Sun, 30 Mar 2025 16:43:23 +0000
Message-ID: <394667.patch.0056f581e058@nixpkgs.nixlore.dev>
In-Reply-To: <394667@nixpkgs.nixlore.dev>
References: <394667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394667/commits/0056f581e0585950146ac0217d099fd6bc810b1a
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docfd/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/docfd/package.nix b/pkgs/by-name/do/docfd/package.nix
index 07d247b8d65c..7038b1d52e1a 100644
--- a/pkgs/by-name/do/docfd/package.nix
+++ b/pkgs/by-name/do/docfd/package.nix
@@ -21,7 +21,7 @@ let
 in
 buildDunePackage' rec {
   pname = "docfd";
-  version = "8.0.3";
+  version = "10.1.3";
 
   minimalOCamlVersion = "5.1";
 
@@ -29,7 +29,7 @@ buildDunePackage' rec {
     owner = "darrenldl";
     repo = "docfd";
     rev = version;
-    hash = "sha256-890/3iBruaQtWwlcvwuz4ujp7+P+5y1/2Axx4Iuik8Q=";
+    hash = "sha256-ZD1nKl/hfidlTGdBnNINt2EmlUmFWaJjSvY3wkyJJcg=";
   };
 
   nativeBuildInputs = [
@@ -42,18 +42,22 @@ buildDunePackage' rec {
     cmdliner
     containers-data
     decompress
+    diet
     digestif
     eio_main
     lwd
     nottui
     notty
+    ocaml_sqlite3
     ocolor
     oseq
     ppx_deriving
     ppxlib
+    progress
     re
     spelll
     timedesc
+    uuseg
     yojson
   ];
 
