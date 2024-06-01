From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] iina: add maintainer donteatoreo
Date: Sat, 01 Jun 2024 22:40:13 +0000
Message-ID: <316529.patch.7173015b46aa@nixpkgs.nixlore.dev>
In-Reply-To: <316529@nixpkgs.nixlore.dev>
References: <316529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316529/commits/7173015b46aa27a081a58d4f83f9540e4d9a2849
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iina/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ii/iina/package.nix b/pkgs/by-name/ii/iina/package.nix
index f53f869e933d..8210f3b72c26 100644
--- a/pkgs/by-name/ii/iina/package.nix
+++ b/pkgs/by-name/ii/iina/package.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3;
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     mainProgram = "iina";
-    maintainers = with maintainers; [ arkivm stepbrobd ];
+    maintainers = with maintainers; [ arkivm donteatoreo stepbrobd ];
   };
 }
