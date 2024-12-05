From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libphidget22: 1.20.20240909 -> 1.21.20241122
Date: Thu, 05 Dec 2024 14:06:11 +0000
Message-ID: <362090.patch.03715c2deba4@nixpkgs.nixlore.dev>
In-Reply-To: <362090@nixpkgs.nixlore.dev>
References: <362090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362090/commits/03715c2deba45ee1ff8a3e9bbe51e90a3cdcac41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libphidget22/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libphidget22/package.nix b/pkgs/by-name/li/libphidget22/package.nix
index 3475b7451fe0..95577d3768d4 100644
--- a/pkgs/by-name/li/libphidget22/package.nix
+++ b/pkgs/by-name/li/libphidget22/package.nix
@@ -6,7 +6,7 @@
   libusb1,
 }:
 let
-  version = "1.20.20240909";
+  version = "1.21.20241122";
 in
 stdenv.mkDerivation {
   pname = "libphidget22";
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://www.phidgets.com/downloads/phidget22/libraries/linux/libphidget22/libphidget22-${version}.tar.gz";
-    hash = "sha256-20Y7cukEzq/Rf2v91SYTC1yCtS4p5aaG4aK8x6/6ebk=";
+    hash = "sha256-6Sib9CSaPUbAdyHfoSgQ6g4oik7+pjb7g79QftSeVIk=";
   };
 
   nativeBuildInputs = [ automake ];
