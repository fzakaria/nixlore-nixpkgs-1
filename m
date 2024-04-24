From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/ob/obj-magic/package.nix
Date: Wed, 24 Apr 2024 20:03:55 +0000
Message-ID: <306627.patch.8811a8fafc24@nixpkgs.nixlore.dev>
In-Reply-To: <306627@nixpkgs.nixlore.dev>
References: <306627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306627/commits/8811a8fafc24b8ba3b72ac81c5b29cf4de900811
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obj-magic/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/obj-magic/package.nix b/pkgs/by-name/ob/obj-magic/package.nix
index 986487d71bd3..4f120323d0a3 100644
--- a/pkgs/by-name/ob/obj-magic/package.nix
+++ b/pkgs/by-name/ob/obj-magic/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    description = "A command line tool for manipulating Wavefront OBJ 3D meshes";
+    description = "Command line tool for manipulating Wavefront OBJ 3D meshes";
     homepage = "https://github.com/tapio/obj-magic";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ lorenz ];
