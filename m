From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] hmcl: 3.5.5 -> 3.5.8
Date: Fri, 17 May 2024 16:49:18 +0000
Message-ID: <312474.patch.8b7d3f318490@nixpkgs.nixlore.dev>
In-Reply-To: <312474@nixpkgs.nixlore.dev>
References: <312474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312474/commits/8b7d3f31849029f1221d5d7501bcb4bfce68c743
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/hmcl/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/hmcl/default.nix b/pkgs/games/hmcl/default.nix
index 2dd9c7b7884e..15908e0d27c0 100644
--- a/pkgs/games/hmcl/default.nix
+++ b/pkgs/games/hmcl/default.nix
@@ -18,9 +18,9 @@
 }:
 
 let
-  version = "3.5.5";
+  version = "3.5.8";
   icon = fetchurl {
-    url = "https://github.com/huanghongxun/HMCL/raw/release-${version}/HMCLauncher/HMCL/HMCL.ico";
+    url = "https://github.com/HMCL-dev/HMCL/raw/release-${version}/HMCLauncher/HMCL/HMCL.ico";
     hash = "sha256-MWp78rP4b39Scz5/gpsjwaJhSu+K9q3S2B2cD/V31MA=";
   };
 in
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   inherit version;
 
   src = fetchurl {
-    url = "https://github.com/huanghongxun/HMCL/releases/download/release-${version}/HMCL-${version}.jar";
+    url = "https://github.com/HMCL-dev/HMCL/releases/download/release-${version}/HMCL-${version}.jar";
     hash = "sha256-bXZF38pd8I8cReuDNrZzDj1hp1Crk+P26JNiikUCg4g=";
   };
 
@@ -92,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "hmcl";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ bot-wxt1221 ];
     inherit (jre.meta) platforms;
   };
 })
