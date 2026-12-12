From: "AiroPi" <47398145+AiroPi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] whatsapp-for-mac: add airopi to maintainers
Date: Sat, 12 Dec 2026 18:59:18 +0000
Message-ID: <601474.patch.4c6d5f75a94c@nixpkgs.nixlore.dev>
In-Reply-To: <601474@nixpkgs.nixlore.dev>
References: <601474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601474/commits/4c6d5f75a94c351d5eec772ed893ad82dcc01903
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f8c4f78bd6be3b8048a0a4db375c723ddd77f932)
---
 pkgs/by-name/wh/whatsapp-for-mac/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whatsapp-for-mac/package.nix b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
index ae02fa961448..ed6d33a886ee 100644
--- a/pkgs/by-name/wh/whatsapp-for-mac/package.nix
+++ b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
@@ -51,7 +51,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Native desktop client for WhatsApp";
     homepage = "https://www.whatsapp.com/";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ iivusly ];
+    maintainers = with lib.maintainers; [
+      iivusly
+      airopi
+    ];
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
