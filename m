From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_09/13]_libgee:_0.20.6_=E2=86=92_0.20.8?=
Date: Sat, 18 Jan 2025 03:30:12 +0000
Message-ID: <374709.patch.33f7469c2c70@nixpkgs.nixlore.dev>
In-Reply-To: <374709@nixpkgs.nixlore.dev>
References: <374709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374709/commits/33f7469c2c7091efc82096abf38984e70dfb3a61
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libgee/-/compare/0.20.6...0.20.8
---
 pkgs/by-name/li/libgee/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgee/package.nix b/pkgs/by-name/li/libgee/package.nix
index ef7856de5efa..151abcac6771 100644
--- a/pkgs/by-name/li/libgee/package.nix
+++ b/pkgs/by-name/li/libgee/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgee";
-  version = "0.20.6";
+  version = "0.20.8";
 
   outputs = [
     "out"
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/libgee/${lib.versions.majorMinor finalAttrs.version}/libgee-${finalAttrs.version}.tar.xz";
-    sha256 = "G/g09eENYMxhJNdO08HdONpkZ4f794ciILi0Bo5HbU0=";
+    sha256 = "GJgVrBQ9iYZxk7DFK33DHzqhCKFfBNa13KK2rfrQsO4=";
   };
 
   nativeBuildInputs = [
