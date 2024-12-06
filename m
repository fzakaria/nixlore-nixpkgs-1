From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libphidget22: 1.20.20240909 -> 1.21.20241122
Date: Fri, 06 Dec 2024 14:45:59 +0000
Message-ID: <362437.patch.98928a7dbebe@nixpkgs.nixlore.dev>
In-Reply-To: <362437@nixpkgs.nixlore.dev>
References: <362437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362437/commits/98928a7dbebef3ae32ed13ca57b607913d5d18f3
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libphidget22/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libphidget22/package.nix b/pkgs/by-name/li/libphidget22/package.nix
index 3475b7451fe0..f3fa7d72f1c6 100644
--- a/pkgs/by-name/li/libphidget22/package.nix
+++ b/pkgs/by-name/li/libphidget22/package.nix
@@ -6,7 +6,8 @@
   libusb1,
 }:
 let
-  version = "1.20.20240909";
+  # This package should be updated together with libphidget22extra
+  version = "1.21.20241122";
 in
 stdenv.mkDerivation {
   pname = "libphidget22";
@@ -14,7 +15,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://www.phidgets.com/downloads/phidget22/libraries/linux/libphidget22/libphidget22-${version}.tar.gz";
-    hash = "sha256-20Y7cukEzq/Rf2v91SYTC1yCtS4p5aaG4aK8x6/6ebk=";
+    hash = "sha256-6Sib9CSaPUbAdyHfoSgQ6g4oik7+pjb7g79QftSeVIk=";
   };
 
   nativeBuildInputs = [ automake ];
