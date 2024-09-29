From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libbde: add bot-wxt1221 as maintainers
Date: Sun, 29 Sep 2024 11:04:54 +0000
Message-ID: <345282.patch.c1e0ff226624@nixpkgs.nixlore.dev>
In-Reply-To: <345282@nixpkgs.nixlore.dev>
References: <345282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345282/commits/c1e0ff226624da009bae71d13997e868f4479a91
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbde/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libbde/package.nix b/pkgs/by-name/li/libbde/package.nix
index 20d509e93eee..c90d41c93e6f 100644
--- a/pkgs/by-name/li/libbde/package.nix
+++ b/pkgs/by-name/li/libbde/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library to access the BitLocker Drive Encryption (BDE) format";
     homepage = "https://github.com/libyal/libbde/";
     license = lib.licenses.lgpl3;
-    maintainers = with lib.maintainers; [ eliasp ];
+    maintainers = with lib.maintainers; [ eliasp bot-wxt1221 ];
     platforms = lib.platforms.all;
   };
 })
