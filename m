From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xclicker: add maintainer gepbird
Date: Sat, 27 Apr 2024 23:28:47 +0000
Message-ID: <307333.patch.aeae55b2f613@nixpkgs.nixlore.dev>
In-Reply-To: <307333@nixpkgs.nixlore.dev>
References: <307333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307333/commits/aeae55b2f613f6b2991b8dbdad2e87c9339b30ea
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xclicker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xc/xclicker/package.nix b/pkgs/by-name/xc/xclicker/package.nix
index abddc24431e5..5c2e178464f5 100644
--- a/pkgs/by-name/xc/xclicker/package.nix
+++ b/pkgs/by-name/xc/xclicker/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://xclicker.xyz/";
     license = lib.licenses.gpl3Only;
     mainProgram = "xclicker";
-    maintainers = with lib.maintainers; [ tomasajt ];
+    maintainers = with lib.maintainers; [ gepbird tomasajt ];
     platforms = lib.platforms.linux;
   };
 })
