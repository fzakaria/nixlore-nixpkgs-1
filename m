From: "Atin Bainada" <61903527+atinba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tuxguitar.maintainers: add atinba
Date: Wed, 18 Dec 2024 18:33:56 +0000
Message-ID: <366251.patch.dbeee7f3ed4e@nixpkgs.nixlore.dev>
In-Reply-To: <366251@nixpkgs.nixlore.dev>
References: <366251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366251/commits/dbeee7f3ed4e3e881a7e8b27c744b9a1cdc9ad4d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxguitar/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
index 72a8fbfda8a1..40b0664fdb20 100644
--- a/pkgs/by-name/tu/tuxguitar/package.nix
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/helge17/tuxguitar";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.lgpl2;
-    maintainers = with lib.maintainers; [ ardumont ];
+    maintainers = with lib.maintainers; [ ardumont atinba ];
     platforms = [ "x86_64-linux" ];
   };
 })
