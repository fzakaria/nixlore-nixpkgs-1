From: "AiroPi" <47398145+AiroPi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] whatsapp-for-mac: add airopi to maintainers
Date: Sat, 12 Dec 2026 18:59:10 +0000
Message-ID: <601473.patch.546eb7e2b233@nixpkgs.nixlore.dev>
In-Reply-To: <601473@nixpkgs.nixlore.dev>
References: <601473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601473/commits/546eb7e2b2336221de87bffc864f65012a5fd793
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f8c4f78bd6be3b8048a0a4db375c723ddd77f932)
---
 pkgs/by-name/wh/whatsapp-for-mac/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whatsapp-for-mac/package.nix b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
index afb42a53d69e..f1a586e276e7 100644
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
