From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyside2-tools: fix
Date: Sat, 23 Nov 2024 15:51:30 +0000
Message-ID: <358472.patch.94d1807832d4@nixpkgs.nixlore.dev>
In-Reply-To: <358472@nixpkgs.nixlore.dev>
References: <358472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358472/commits/94d1807832d4ecb8e4c81b9ff2cba27eb7f029cb
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyside2-tools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyside2-tools/default.nix b/pkgs/development/python-modules/pyside2-tools/default.nix
index 0bfcb985d949..c9d8af700979 100644
--- a/pkgs/development/python-modules/pyside2-tools/default.nix
+++ b/pkgs/development/python-modules/pyside2-tools/default.nix
@@ -5,6 +5,7 @@
   stdenv,
   cmake,
   qt5,
+  distutils,
   shiboken2,
   pyside2,
 }:
@@ -27,6 +28,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     cmake
+    distutils
     wrapPython
   ];
   propagatedBuildInputs = [
