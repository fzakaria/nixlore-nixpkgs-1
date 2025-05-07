From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch-joypad-autoconfig: 1.20.0 -> 1.21.1
Date: Wed, 07 May 2025 06:40:40 +0000
Message-ID: <404856.patch.3faf2060a3bc@nixpkgs.nixlore.dev>
In-Reply-To: <404856@nixpkgs.nixlore.dev>
References: <404856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404856/commits/3faf2060a3bcc45a769af2864d945140463a1a36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-joypad-autoconfig/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-joypad-autoconfig/package.nix b/pkgs/by-name/re/retroarch-joypad-autoconfig/package.nix
index 7205a20196dd..7f4c0c8e163f 100644
--- a/pkgs/by-name/re/retroarch-joypad-autoconfig/package.nix
+++ b/pkgs/by-name/re/retroarch-joypad-autoconfig/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "retroarch-joypad-autoconfig";
-  version = "1.20.0";
+  version = "1.21.1";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "retroarch-joypad-autoconfig";
     rev = "v${version}";
-    hash = "sha256-TdNyQOMLBgwpeYDE8qrRrIMUYcagiBJ02rSVU4Ycn1o=";
+    hash = "sha256-yLxJaHvscNHvuX1ak1bQ1yGMYv5yO4gTj53neT+JsRo=";
   };
 
   makeFlags = [
