From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybar: remove unused date dependency
Date: Sat, 05 Jul 2025 18:22:33 +0000
Message-ID: <422762.patch.6d34287f8941@nixpkgs.nixlore.dev>
In-Reply-To: <422762@nixpkgs.nixlore.dev>
References: <422762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422762/commits/6d34287f89412f9a4aafaff66d4d022ec228d525
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not needed since
https://github.com/Alexays/Waybar/commit/86a38980e4a2eb242379b9221b06784d3e0d3eef

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/wa/waybar/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
index b9935d5e7d1a..1528eb3f2653 100644
--- a/pkgs/by-name/wa/waybar/package.nix
+++ b/pkgs/by-name/wa/waybar/package.nix
@@ -13,7 +13,6 @@
   gpsd,
   gtk-layer-shell,
   gtkmm3,
-  howard-hinnant-date,
   iniparser,
   jsoncpp,
   libcava,
@@ -119,7 +118,6 @@ stdenv.mkDerivation (finalAttrs: {
     [
       gtk-layer-shell
       gtkmm3
-      howard-hinnant-date
       jsoncpp
       libsigcxx
       libxkbcommon
