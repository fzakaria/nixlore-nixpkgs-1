From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnomeExtensions.easyScreenCast: remove doronbehar from maintainers
Date: Sat, 12 Apr 2025 13:53:02 +0000
Message-ID: <398148.patch.acb77f4547ee@nixpkgs.nixlore.dev>
In-Reply-To: <398148@nixpkgs.nixlore.dev>
References: <398148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398148/commits/acb77f4547ee10bdae780e6ac3622218073a9884
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use https://git.dec05eba.com/gpu-screen-recorder-gtk/ instead
(packaged with the same name).
---
 pkgs/desktops/gnome/extensions/EasyScreenCast/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/extensions/EasyScreenCast/default.nix b/pkgs/desktops/gnome/extensions/EasyScreenCast/default.nix
index d3810a4470af..094b042a78a9 100644
--- a/pkgs/desktops/gnome/extensions/EasyScreenCast/default.nix
+++ b/pkgs/desktops/gnome/extensions/EasyScreenCast/default.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Simplifies the use of the video recording function integrated in gnome shell";
     homepage = "https://github.com/EasyScreenCast/EasyScreenCast";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ doronbehar ];
+    maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.linux;
   };
 })
