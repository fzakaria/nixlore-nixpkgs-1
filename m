From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libphidget22extra: 1.20.20240909 -> 1.21.20241122
Date: Fri, 06 Dec 2024 14:46:00 +0000
Message-ID: <362437.patch.25888d5201bb@nixpkgs.nixlore.dev>
In-Reply-To: <362437@nixpkgs.nixlore.dev>
References: <362437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362437/commits/25888d5201bbdb5088013a4cfe9ddca43cd15fec
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libphidget22extra/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libphidget22extra/package.nix b/pkgs/by-name/li/libphidget22extra/package.nix
index ec02cde4baaa..1072b798b42f 100644
--- a/pkgs/by-name/li/libphidget22extra/package.nix
+++ b/pkgs/by-name/li/libphidget22extra/package.nix
@@ -7,7 +7,9 @@
   libphidget22,
 }:
 let
-  version = "1.20.20240909";
+
+  # This package should be updated together with libphidget22
+  version = "1.21.20241122";
 in
 stdenv.mkDerivation {
   pname = "libphidget22extra";
@@ -15,7 +17,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://www.phidgets.com/downloads/phidget22/libraries/linux/libphidget22extra/libphidget22extra-${version}.tar.gz";
-    hash = "sha256-/08pzaGeWSAbHezE0BOayWdp+iv+DtrHMVN7CJlZAJc=";
+    hash = "sha256-l8lwEpdR87U2pb0jOAkrI/157B+87QvSVtAtOfedaBo=";
   };
 
   nativeBuildInputs = [ automake ];
