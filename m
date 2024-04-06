From: "Callum Dunster" <cdunster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] fixup! wps-fonts: add new font package for WPS Office
Date: Sat, 06 Apr 2024 08:30:26 +0000
Message-ID: <302040.patch.8b5d05986341@nixpkgs.nixlore.dev>
In-Reply-To: <302040@nixpkgs.nixlore.dev>
References: <302040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302040/commits/8b5d05986341d061c16f68686d27bb7981437a57
X-GitHub-Login: cdunster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/by-name/wp/wps-fonts/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wp/wps-fonts/package.nix b/pkgs/by-name/wp/wps-fonts/package.nix
index 1033c0cc2463..7f68f558b5c7 100644
--- a/pkgs/by-name/wp/wps-fonts/package.nix
+++ b/pkgs/by-name/wp/wps-fonts/package.nix
@@ -37,7 +37,9 @@ stdenvNoCC.mkDerivation rec {
   meta = {
     homepage = "https://github.com/dv-anomaly/wps-fonts";
     description = "Fonts required by WPS Office";
+    license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ cdunster ];
+    platforms = lib.platforms.all;
   };
 }
 
