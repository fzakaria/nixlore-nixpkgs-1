From: "Callum Dunster" <cdunster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] fixup! wps-fonts: add new font package for WPS Office
Date: Sat, 06 Apr 2024 08:30:27 +0000
Message-ID: <302040.patch.5727abd49146@nixpkgs.nixlore.dev>
In-Reply-To: <302040@nixpkgs.nixlore.dev>
References: <302040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302040/commits/5727abd4914646d90e6477a4daa7a1d83b04d6e1
X-GitHub-Login: cdunster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/by-name/wp/wps-fonts/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wp/wps-fonts/package.nix b/pkgs/by-name/wp/wps-fonts/package.nix
index 7f68f558b5c7..c8e9be2f9e4d 100644
--- a/pkgs/by-name/wp/wps-fonts/package.nix
+++ b/pkgs/by-name/wp/wps-fonts/package.nix
@@ -35,7 +35,7 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   meta = {
-    homepage = "https://github.com/dv-anomaly/wps-fonts";
+    homepage = "https://github.com/dv-anomaly/ttf-wps-fonts";
     description = "Fonts required by WPS Office";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ cdunster ];
