From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] menu-cache: modernize, fix license and homepage
Date: Fri, 06 Jun 2025 10:12:58 +0000
Message-ID: <414483.patch.23079ca3cd68@nixpkgs.nixlore.dev>
In-Reply-To: <414483@nixpkgs.nixlore.dev>
References: <414483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414483/commits/23079ca3cd682996244342b0d75baec416df5945
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/menu-cache/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/menu-cache/package.nix b/pkgs/by-name/me/menu-cache/package.nix
index 34e522e6f797..85ee7b390a16 100644
--- a/pkgs/by-name/me/menu-cache/package.nix
+++ b/pkgs/by-name/me/menu-cache/package.nix
@@ -33,8 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Library to read freedesktop.org menu files";
-    homepage = "https://blog.lxde.org/tag/menu-cache/";
-    license = lib.licenses.gpl2Plus;
+    homepage = "https://github.com/lxde/menu-cache";
+    license = lib.licenses.lgpl21Plus;
     maintainers = [ lib.maintainers.ttuegel ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
