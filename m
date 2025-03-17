From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-pinyin-minecraft: 0.1.20240629 -> 0.1.20250315
Date: Mon, 17 Mar 2025 09:42:25 +0000
Message-ID: <390621.patch.969303a09a08@nixpkgs.nixlore.dev>
In-Reply-To: <390621@nixpkgs.nixlore.dev>
References: <390621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390621/commits/969303a09a08c4e6c89859396bb8118effff14eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-pinyin-minecraft/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-pinyin-minecraft/package.nix b/pkgs/by-name/fc/fcitx5-pinyin-minecraft/package.nix
index 3abca1915695..ecd8fd7dddf9 100644
--- a/pkgs/by-name/fc/fcitx5-pinyin-minecraft/package.nix
+++ b/pkgs/by-name/fc/fcitx5-pinyin-minecraft/package.nix
@@ -6,11 +6,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "fcitx5-pinyin-minecraft";
-  version = "0.1.20240629";
+  version = "0.1.20250315";
 
   src = fetchurl {
     url = "https://github.com/oldherl/fcitx5-pinyin-minecraft/releases/download/${finalAttrs.version}/minecraft-cn.dict";
-    hash = "sha256-uD/ADL+JGdSYiNz6XIqJB0Y0IU6Jf56q5g7xG2o3a+E=";
+    hash = "sha256-7BKNsxlIxEch4cTEcp4jFnIdyv7ifbtJ8HCIMX5G2U8=";
   };
 
   dontUnpack = true;
