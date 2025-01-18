From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/6]_pangomm=5F2=5F48:_2.54.0_=E2=86=92_2.56.1?=
Date: Sat, 18 Jan 2025 03:59:19 +0000
Message-ID: <374714.patch.011db9c210d5@nixpkgs.nixlore.dev>
In-Reply-To: <374714@nixpkgs.nixlore.dev>
References: <374714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374714/commits/011db9c210d52f7d0fad3cd9b08b397d84361c05
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/pangomm/-/compare/2.54.0...2.56.1
---
 pkgs/development/libraries/pangomm/2.48.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/pangomm/2.48.nix b/pkgs/development/libraries/pangomm/2.48.nix
index 748b961c6531..79d65cfab329 100644
--- a/pkgs/development/libraries/pangomm/2.48.nix
+++ b/pkgs/development/libraries/pangomm/2.48.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation rec {
   pname = "pangomm";
-  version = "2.54.0";
+  version = "2.56.1";
 
   outputs = [
     "out"
@@ -23,8 +23,8 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-Slsf0bfEehr0UnfqgrWr6sqOCPsQon2qY5TPiNdOes8=";
+    url = "mirror://gnome/sources/pangomm/${lib.versions.majorMinor version}/pangomm-${version}.tar.xz";
+    hash = "sha256-U59apg6b3GuVW7RI4qYswUVidE32kCWAQPu3S/iFdV0=";
   };
 
   nativeBuildInputs =
@@ -48,8 +48,8 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
-      attrPath = "${pname}_2_48";
+      packageName = "pangomm";
+      attrPath = "pangomm_2_48";
       versionPolicy = "odd-unstable";
     };
   };
