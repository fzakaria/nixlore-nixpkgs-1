From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mcuboot-imgtool: apply nixfmt-rfc-style
Date: Mon, 20 May 2024 18:32:49 +0000
Message-ID: <313200.patch.b36536b83a22@nixpkgs.nixlore.dev>
In-Reply-To: <313200@nixpkgs.nixlore.dev>
References: <313200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313200/commits/b36536b83a22396ae61b4d8008a5b519fc4e1858
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 pkgs/by-name/mc/mcuboot-imgtool/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mc/mcuboot-imgtool/package.nix b/pkgs/by-name/mc/mcuboot-imgtool/package.nix
index 50ff8f884f9b..539bba22f46a 100644
--- a/pkgs/by-name/mc/mcuboot-imgtool/package.nix
+++ b/pkgs/by-name/mc/mcuboot-imgtool/package.nix
@@ -1,7 +1,8 @@
-{ lib
-, fetchPypi
-, python3Packages
-, nix-update-script
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -17,9 +18,7 @@ python3Packages.buildPythonApplication rec {
 
   passthru.updateScript = nix-update-script { };
 
-  nativeBuildInputs = with python3Packages; [
-    setuptools
-  ];
+  nativeBuildInputs = with python3Packages; [ setuptools ];
 
   propagatedBuildInputs = with python3Packages; [
     cbor2
