From: "L-Trump" <ltrump@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] snipaste: 2.9.2-Beta -> 2.10.2
Date: Thu, 17 Oct 2024 15:43:02 +0000
Message-ID: <349305.patch.77514565aef4@nixpkgs.nixlore.dev>
In-Reply-To: <349305@nixpkgs.nixlore.dev>
References: <349305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349305/commits/77514565aef4cc2bd8fab96949c34317f2c687a6
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snipaste/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snipaste/package.nix b/pkgs/by-name/sn/snipaste/package.nix
index 45b35d04d68e..ebdcd47936b5 100644
--- a/pkgs/by-name/sn/snipaste/package.nix
+++ b/pkgs/by-name/sn/snipaste/package.nix
@@ -5,18 +5,21 @@
 }:
 appimageTools.wrapType2 rec {
   pname = "snipaste";
-  version = "2.9.2-Beta";
+  version = "2.10.2";
 
   src = fetchurl {
     url = "https://download.snipaste.com/archives/Snipaste-${version}-x86_64.AppImage";
-    hash = "sha256-oV69uABjzkbQdwb+1wRRxszhrwI4uyzhQZ4aXBnyeo8=";
+    hash = "sha256-u9e2d9ZpHDbDIsFkseOdJX2Kspn9TkhFfZxbeielDA8=";
   };
 
   meta = {
     description = "Screenshot tools";
     homepage = "https://www.snipaste.com/";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
+    maintainers = with lib.maintainers; [
+      luftmensch-luftmensch
+      ltrump
+    ];
     mainProgram = "snipaste";
     platforms = [ "x86_64-linux" ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
