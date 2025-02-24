From: "xrtxn" <mihok.martin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jpexs: 20.1.0 -> 22.0.2
Date: Mon, 24 Feb 2025 13:25:02 +0000
Message-ID: <384763.patch.04e134d53d83@nixpkgs.nixlore.dev>
In-Reply-To: <384763@nixpkgs.nixlore.dev>
References: <384763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384763/commits/04e134d53d8355a84e8a29896193f9a7f2786374
X-GitHub-Login: xrtxn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jpexs/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jp/jpexs/package.nix b/pkgs/by-name/jp/jpexs/package.nix
index 02fb80bdad06..5a81f3d79daa 100644
--- a/pkgs/by-name/jp/jpexs/package.nix
+++ b/pkgs/by-name/jp/jpexs/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "jpexs";
-  version = "20.1.0";
+  version = "22.0.2";
 
   src = fetchzip {
     url = "https://github.com/jindrapetrik/jpexs-decompiler/releases/download/version${version}/ffdec_${version}.zip";
-    hash = "sha256-ytGtylhyNSdKfuPclZRJasOb/cskW65hMd4NM/q+/Ko=";
+    hash = "sha256-YgcUzJYGbC0KTfMg3eQFxQyyLtjmer3VkQmb6XrlCFY=";
     stripRoot = false;
   };
 
@@ -62,6 +62,8 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.gpl3;
     platforms = jdk8.meta.platforms;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      xrtxn
+    ];
   };
 }
