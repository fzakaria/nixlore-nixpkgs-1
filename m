From: "Tushar" <github@ditsuke.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsapp-for-mac: 2.24.11.85 -> 2.24.20.79
Date: Sat, 26 Oct 2024 00:20:02 +0000
Message-ID: <351310.patch.1cf4bc6b8127@nixpkgs.nixlore.dev>
In-Reply-To: <351310@nixpkgs.nixlore.dev>
References: <351310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351310/commits/1cf4bc6b8127f8843e7cc6467b615a72c19fdc3b
X-GitHub-Login: ditsuke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatsapp-for-mac/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whatsapp-for-mac/package.nix b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
index 4b46bc1aeea5..7d6296f10684 100644
--- a/pkgs/by-name/wh/whatsapp-for-mac/package.nix
+++ b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "whatsapp-for-mac";
-  version = "2.24.11.85";
+  version = "2.24.20.79";
 
   src = fetchzip {
     extension = "zip";
     name = "WhatsApp.app";
     url = "https://web.whatsapp.com/desktop/mac_native/release/?version=${finalAttrs.version}&extension=zip&configuration=Release&branch=relbranch";
-    hash = "sha256-vbgym7AfRi6kzZVMPRA6lP+6pL8cXnR7yt9hWPnt3+E=";
+    hash = "sha256-bDYal+tvPE+7dQJwWVscUlD9+PZNToudCW/YQhFMqW0=";
   };
 
   dontConfigure = true;
