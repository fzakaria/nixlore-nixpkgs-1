From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_14/66]_glibmm=5F2=5F68:_2.82.0_=E2=86=92_2.83.1?=
Date: Thu, 27 Mar 2025 16:31:28 +0000
Message-ID: <393771.patch.673762048e6f@nixpkgs.nixlore.dev>
In-Reply-To: <393771@nixpkgs.nixlore.dev>
References: <393771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393771/commits/673762048e6f3ea24a07fb37de9bd4c30e51da52
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/glibmm/-/compare/2.82.0...2.83.1
---
 pkgs/development/libraries/glibmm/2.68.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibmm/2.68.nix b/pkgs/development/libraries/glibmm/2.68.nix
index cb7054fe3398..185ba6ec9b12 100644
--- a/pkgs/development/libraries/glibmm/2.68.nix
+++ b/pkgs/development/libraries/glibmm/2.68.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation rec {
   pname = "glibmm";
-  version = "2.82.0";
+  version = "2.83.1";
 
   outputs = [
     "out"
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-OGhM/zFyc2FcZ7j6mAbxYpnVHlUG2bkJuuFbWJ+pnLY=";
+    hash = "sha256-aDUKgjwz2orPsSY3FbsAKjbGg0a9RMGaxMPwvRkP0rE=";
   };
 
   nativeBuildInputs = [
