From: "Ivan Kovalev" <ivan@ikovalev.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fmt vulkan-loader
Date: Sat, 25 Jan 2025 01:57:47 +0000
Message-ID: <376563.patch.65409266d461@nixpkgs.nixlore.dev>
In-Reply-To: <376563@nixpkgs.nixlore.dev>
References: <376563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376563/commits/65409266d461cee25a67cfd150603100234d366b
X-GitHub-Login: shokerplz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkan-loader/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-loader/package.nix b/pkgs/by-name/vu/vulkan-loader/package.nix
index 0f34bb831dbc..10747072d67e 100644
--- a/pkgs/by-name/vu/vulkan-loader/package.nix
+++ b/pkgs/by-name/vu/vulkan-loader/package.nix
@@ -27,8 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-qPknv8BvfJoewFfORXsFZlUnae36czHfOPXmtGccrOk=";
   };
 
-  patches =
-    [ ./fix-pkgconfig.patch ];
+  patches = [ ./fix-pkgconfig.patch ];
 
   nativeBuildInputs = [
     cmake
