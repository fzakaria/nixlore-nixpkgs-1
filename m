From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch-joypad-autoconfig: 1.19.0 -> 1.20.0
Date: Sat, 11 Jan 2025 16:26:03 +0000
Message-ID: <372973.patch.cb74b47befda@nixpkgs.nixlore.dev>
In-Reply-To: <372973@nixpkgs.nixlore.dev>
References: <372973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372973/commits/cb74b47befdac51d0117196874b27fe894f2d5d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-joypad-autoconfig/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-joypad-autoconfig/package.nix b/pkgs/by-name/re/retroarch-joypad-autoconfig/package.nix
index 4f30dbf97d8b..e72bde6a8e91 100644
--- a/pkgs/by-name/re/retroarch-joypad-autoconfig/package.nix
+++ b/pkgs/by-name/re/retroarch-joypad-autoconfig/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "retroarch-joypad-autoconfig";
-  version = "1.19.0";
+  version = "1.20.0";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "retroarch-joypad-autoconfig";
     rev = "v${version}";
-    hash = "sha256-iwxTMwGHix2K5UyjBWFamyo3nVULxwbIF+djyQWz5L0=";
+    hash = "sha256-TdNyQOMLBgwpeYDE8qrRrIMUYcagiBJ02rSVU4Ycn1o=";
   };
 
   makeFlags = [
