From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rclone-ui: remove incorrect duplicate libsoup dependency
Date: Sun, 20 Apr 2025 11:09:55 +0000
Message-ID: <400316.patch.6699f5c2cf80@nixpkgs.nixlore.dev>
In-Reply-To: <400316@nixpkgs.nixlore.dev>
References: <400316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400316/commits/6699f5c2cf8047947809889300ef5a5ca50647c7
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rclone-ui/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/rc/rclone-ui/package.nix b/pkgs/by-name/rc/rclone-ui/package.nix
index d9320d6fe6ea..0db1c5d2cb26 100644
--- a/pkgs/by-name/rc/rclone-ui/package.nix
+++ b/pkgs/by-name/rc/rclone-ui/package.nix
@@ -12,7 +12,6 @@
   wrapGAppsHook3,
 
   openssl,
-  libsoup_2_4,
   webkitgtk_4_1,
   glib-networking,
   libappindicator,
@@ -62,7 +61,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
-    libsoup_2_4
     webkitgtk_4_1
     glib-networking
     libappindicator
