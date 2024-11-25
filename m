From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyside2-tools: fix
Date: Mon, 25 Nov 2024 16:49:33 +0000
Message-ID: <359048.patch.08f43bdfbfa7@nixpkgs.nixlore.dev>
In-Reply-To: <359048@nixpkgs.nixlore.dev>
References: <359048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359048/commits/08f43bdfbfa7e2eb373d1fc4d8e4e53016271cfe
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 84d3fd1fab9f731967f8b708fb151cdd9060d929)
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
