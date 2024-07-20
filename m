From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyqtwebengine: 5.15.6 -> 5.15.7
Date: Sat, 20 Jul 2024 01:03:06 +0000
Message-ID: <328557.patch.6f3a459d1caf@nixpkgs.nixlore.dev>
In-Reply-To: <328557@nixpkgs.nixlore.dev>
References: <328557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328557/commits/6f3a459d1cafc42dcb41c69d8438eee18a3993c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqtwebengine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
index e8b1da7fdc87..29e508ab94a0 100644
--- a/pkgs/development/python-modules/pyqtwebengine/default.nix
+++ b/pkgs/development/python-modules/pyqtwebengine/default.nix
@@ -29,7 +29,7 @@ in
 buildPythonPackage (
   rec {
     pname = "pyqtwebengine";
-    version = "5.15.6";
+    version = "5.15.7";
     format = "pyproject";
 
     disabled = isPy27;
@@ -37,7 +37,7 @@ buildPythonPackage (
     src = fetchPypi {
       pname = "PyQtWebEngine";
       inherit version;
-      hash = "sha256-riQe8qYceCk5xYtSwq6lOtmbMPOTTINY1eCm67P9ByE=";
+      hash = "sha256-8SGsbkovlqwolhm8/Df2Tmg2LySjRlU/XWxC76Qiik0=";
     };
 
     postPatch = ''
