From: "Divit Mittal" <17973568+DivitMittal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] whatsapp-for-mac: updating hash for 2.25.8.76
Date: Wed, 02 Apr 2025 05:53:12 +0000
Message-ID: <395382.patch.71acff0c7eec@nixpkgs.nixlore.dev>
In-Reply-To: <395382@nixpkgs.nixlore.dev>
References: <395382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395382/commits/71acff0c7eec4bd9d0e667900610caec8c7e340a
X-GitHub-Login: DivitMittal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatsapp-for-mac/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whatsapp-for-mac/package.nix b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
index 3935cb41af06..c48521d91839 100644
--- a/pkgs/by-name/wh/whatsapp-for-mac/package.nix
+++ b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     extension = "zip";
     name = "WhatsApp.app";
     url = "https://web.whatsapp.com/desktop/mac_native/release/?version=${finalAttrs.version}&extension=zip&configuration=Release&branch=relbranch";
-    hash = "sha256-FnXW3l4JUdJkDQ7eASlDeUzRdZ2N5l3WvEKcuBuE0nY=";
+    hash = "sha256-yrQSGnAr5qDNZ7ouqxHlYed2SLBCOu66aKFOzyiegaU=";
   };
 
   dontConfigure = true;
