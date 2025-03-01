From: "Dr. Void" <dr.void_industries@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] Abnes-font: init 1.0.0 - removed trailing whitespace
Date: Sat, 01 Mar 2025 22:25:27 +0000
Message-ID: <386241.patch.43d1aaf0270a@nixpkgs.nixlore.dev>
In-Reply-To: <386241@nixpkgs.nixlore.dev>
References: <386241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386241/commits/43d1aaf0270aa299ea65a570c697be1f9bdd1b89
X-GitHub-Login: DrVoidest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/abnes-font/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/abnes-font/default.nix b/pkgs/data/fonts/abnes-font/default.nix
index 8879605ed9be..956ed84f3714 100644
--- a/pkgs/data/fonts/abnes-font/default.nix
+++ b/pkgs/data/fonts/abnes-font/default.nix
@@ -1,4 +1,4 @@
-{ 
+{
   stdenvNoCC,
   fetchzip,
   lib,
@@ -6,7 +6,7 @@
 stdenvNoCC.mkDerivation {
   pname = "abnes-font";
   version = "1.0.0";
-  
+
   src = fetchzip {
     url = "https://fonts.resourceboy.com/file/rb-fonts/2024/08/58962/Abnes-Font.zip";
     hash = "sha256-x/AhooCW0+JF66kNaY96iB3+HpAd+l6QJ3bDZxf1xXk=";
@@ -27,9 +27,9 @@ stdenvNoCC.mkDerivation {
 
   meta = {
     description = "Abnes Font made by 177 Studio free only for indivduals";
-    homepage = "https://177studio.com/product/abnes-elegant-sans-serif-font/"; 
+    homepage = "https://177studio.com/product/abnes-elegant-sans-serif-font/";
     license = lib.licenses.unfreeRedistributable;
-    platforms = lib.platforms.all; 
+    platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
       DrVoidest
     ];
