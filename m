From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_072/100]_mutter:_48.beta_=E2=86=92_48.rc?=
Date: Fri, 09 May 2025 02:52:15 +0000
Message-ID: <405453.patch.ce55d91e6d90@nixpkgs.nixlore.dev>
In-Reply-To: <405453@nixpkgs.nixlore.dev>
References: <405453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405453/commits/ce55d91e6d909716eac20e9a4a7bb4f6aa04cefe
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/mutter/-/compare/48.beta...48.rc

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/by-name/mu/mutter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index 7d6bea0bd113..2d498a33d073 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -71,7 +71,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mutter";
-  version = "48.beta";
+  version = "48.rc";
 
   outputs = [
     "out"
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/mutter/${lib.versions.major finalAttrs.version}/mutter-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Li/WoCTUpbD+2aNPTKJfyVBf6E8E2gzV3JAbcNhoujE=";
+    hash = "sha256-QzjYVCQmpwjYBCf1sZ8fhmg8BOxuL0NHmrsosRWrqG8=";
   };
 
   mesonFlags = [
