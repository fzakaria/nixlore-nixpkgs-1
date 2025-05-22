From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apptools: 5.3.0 -> 5.3.1
Date: Thu, 22 May 2025 13:07:54 +0000
Message-ID: <409760.patch.e2c859844524@nixpkgs.nixlore.dev>
In-Reply-To: <409760@nixpkgs.nixlore.dev>
References: <409760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409760/commits/e2c8598445241919aae90cc97139d1a55610c1e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apptools/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/apptools/default.nix b/pkgs/development/python-modules/apptools/default.nix
index abd1f5b5cc43..e3907b29a46f 100644
--- a/pkgs/development/python-modules/apptools/default.nix
+++ b/pkgs/development/python-modules/apptools/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "apptools";
-  version = "5.3.0";
+  version = "5.3.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "enthought";
     repo = "apptools";
     tag = version;
-    hash = "sha256-qNtDHmvl5HbtdbjnugVM7CKVCW+ysAwRB9e2Ounh808=";
+    hash = "sha256-46QiVLWdlM89GMCIqVNuNGJjT2nwWJ1c6DyyvEPcceQ=";
   };
 
   build-system = [ setuptools ];
@@ -57,7 +57,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Set of packages that Enthought has found useful in creating a number of applications";
     homepage = "https://github.com/enthought/apptools";
-    changelog = "https://github.com/enthought/apptools/releases/tag/${version}";
+    changelog = "https://github.com/enthought/apptools/releases/tag/${src.tag}";
     license = licenses.bsdOriginal;
     maintainers = with maintainers; [ ];
   };
