From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] man-pages: 6.13 -> 6.14
Date: Sun, 11 May 2025 05:23:34 +0000
Message-ID: <406072.patch.bd1da829a63c@nixpkgs.nixlore.dev>
In-Reply-To: <406072@nixpkgs.nixlore.dev>
References: <406072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406072/commits/bd1da829a63c623879eaf0ddc6aa04875182636a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://lore.kernel.org/linux-man/20250509131107.GE3017@cventin.lip.ens-lyon.fr/T/#m5bcdc14aa2794cd12f0b0a97940d9e2af8d91291
---
 pkgs/by-name/ma/man-pages/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/man-pages/package.nix b/pkgs/by-name/ma/man-pages/package.nix
index 8c58e914c09b..c08e85b2ebcb 100644
--- a/pkgs/by-name/ma/man-pages/package.nix
+++ b/pkgs/by-name/ma/man-pages/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "man-pages";
-  version = "6.13";
+  version = "6.14";
 
   src = fetchurl {
     url = "mirror://kernel/linux/docs/man-pages/man-pages-${finalAttrs.version}.tar.xz";
-    hash = "sha256-osigwu/oqXjOUc6ABGHrnokx8SzHukt/qjCCtpun8Sw=";
+    hash = "sha256-ceEwZ7eABEsvNy7sJfQgm8BBPMMq9xQUHvPSLSHq6OM=";
   };
 
   nativeInstallCheckInputs = [ man ];
