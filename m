From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickup: 3.3.79 -> 3.5.87
Date: Sat, 19 Apr 2025 02:11:19 +0000
Message-ID: <399926.patch.56f4097598b5@nixpkgs.nixlore.dev>
In-Reply-To: <399926@nixpkgs.nixlore.dev>
References: <399926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399926/commits/56f4097598b502ad9f2f53d2d68735d6283e870e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickup/package.nix b/pkgs/by-name/cl/clickup/package.nix
index e0d2a9e8b4c3..4d1ec6b6030b 100644
--- a/pkgs/by-name/cl/clickup/package.nix
+++ b/pkgs/by-name/cl/clickup/package.nix
@@ -7,12 +7,12 @@
 }:
 let
   pname = "clickup";
-  version = "3.3.79";
+  version = "3.5.87";
 
   src = fetchurl {
     # Using archive.org because the website doesn't store older versions of the software.
-    url = "https://web.archive.org/web/20240601173958/https%3A%2F%2Fdesktop.clickup.com%2Flinux";
-    hash = "sha256-jAOYDX9j+ZTqWsSg0rEckKZnErgsIV6+CtUv3M3wNqM=";
+    url = "https://web.archive.org/web/20250419020454/https://desktop.clickup.com/linux";
+    hash = "sha256-+Et+N8ZR5pJ8dvsU/tZa+LLpatooTnq3D24c6t1NS18=";
   };
 
   appimage = appimageTools.wrapType2 {
