From: "Dr. Void" <dr.void_industries@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Abnes-font: init 1.0.0 - Corrected upstream url and update description
Date: Sat, 01 Mar 2025 22:25:30 +0000
Message-ID: <386241.patch.46413d9fd7b8@nixpkgs.nixlore.dev>
In-Reply-To: <386241@nixpkgs.nixlore.dev>
References: <386241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386241/commits/46413d9fd7b8f7beea9956f46ba18d35b5c3678c
X-GitHub-Login: DrVoidest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/abnes-font/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/abnes-font/default.nix b/pkgs/by-name/abnes-font/default.nix
index 956ed84f3714..af027c083ad2 100644
--- a/pkgs/by-name/abnes-font/default.nix
+++ b/pkgs/by-name/abnes-font/default.nix
@@ -8,7 +8,7 @@ stdenvNoCC.mkDerivation {
   version = "1.0.0";
 
   src = fetchzip {
-    url = "https://fonts.resourceboy.com/file/rb-fonts/2024/08/58962/Abnes-Font.zip";
+    url = "https://befonts.com/wp-content/uploads/2020/10/abnes.zip";
     hash = "sha256-x/AhooCW0+JF66kNaY96iB3+HpAd+l6QJ3bDZxf1xXk=";
     stripRoot = false;
   };
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation {
   '';
 
   meta = {
-    description = "Abnes Font made by 177 Studio free only for indivduals";
+    description = "Font made by 177 Studio free for personal use.";
     homepage = "https://177studio.com/product/abnes-elegant-sans-serif-font/";
     license = lib.licenses.unfreeRedistributable;
     platforms = lib.platforms.all;
