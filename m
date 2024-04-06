From: "Callum Dunster" <cdunster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] fixup! wps-fonts: add new font package for WPS Office
Date: Sat, 06 Apr 2024 08:30:28 +0000
Message-ID: <302040.patch.719250b52597@nixpkgs.nixlore.dev>
In-Reply-To: <302040@nixpkgs.nixlore.dev>
References: <302040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302040/commits/719250b52597673806fd5932e76aee6fe7440c9c
X-GitHub-Login: cdunster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wps-fonts/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wp/wps-fonts/package.nix b/pkgs/by-name/wp/wps-fonts/package.nix
index c8e9be2f9e4d..bf4359f443a0 100644
--- a/pkgs/by-name/wp/wps-fonts/package.nix
+++ b/pkgs/by-name/wp/wps-fonts/package.nix
@@ -4,7 +4,7 @@
 }:
 
 stdenvNoCC.mkDerivation rec {
-  pname = "wps-fonts";
+  pname = "ttf-wps-fonts";
   version = "0-unstable-2017-08-16";
 
   src = fetchFromGitHub {
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation rec {
 
 
   installPhase = ''
-    FONT_PATH="$out/share/fonts/wps-fonts"
+    FONT_PATH="$out/share/fonts/ttf-wps-fonts"
     echo -e "\nFonts will be installed in: "$FONT_PATH
 
     if [ ! -d "$FONT_PATH" ]; then
