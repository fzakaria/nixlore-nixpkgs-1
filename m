From: "Aurelia" <aurelia@acuteaura.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rose-pine-kvantum: fix license
Date: Sun, 15 Jun 2025 09:11:51 +0000
Message-ID: <416910.patch.975ef004157d@nixpkgs.nixlore.dev>
In-Reply-To: <416910@nixpkgs.nixlore.dev>
References: <416910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416910/commits/975ef004157d64bd8b0c24129fbd8711bda7499a
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref: https://github.com/rose-pine/kvantum/commit/48edf9e2d772b166ed50af3e182a19196e5d3fe6
---
 pkgs/by-name/ro/rose-pine-kvantum/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rose-pine-kvantum/package.nix b/pkgs/by-name/ro/rose-pine-kvantum/package.nix
index ea0b6a3ed42c..75848bfddc8a 100644
--- a/pkgs/by-name/ro/rose-pine-kvantum/package.nix
+++ b/pkgs/by-name/ro/rose-pine-kvantum/package.nix
@@ -31,6 +31,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/rose-pine/kvantum";
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ amadaluzia ];
-    license = lib.licenses.unfree; # rose-pine/kvantum#1
+    license = lib.licenses.mit;
   };
 })
