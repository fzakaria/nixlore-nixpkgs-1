From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python313Packages.pluggy: 1.5.0 -> 1.6.0
Date: Sat, 17 May 2025 22:56:30 +0000
Message-ID: <408185.patch.6f6c859859ee@nixpkgs.nixlore.dev>
In-Reply-To: <408185@nixpkgs.nixlore.dev>
References: <408185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408185/commits/6f6c859859ee0ec46eeb67ab1e8cd8b11a9f63ab
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pytest-dev/pluggy/blob/refs/tags/1.6.0/CHANGELOG.rst
---
 pkgs/development/python-modules/pluggy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pluggy/default.nix b/pkgs/development/python-modules/pluggy/default.nix
index 0db2939c705d..b86243c009fb 100644
--- a/pkgs/development/python-modules/pluggy/default.nix
+++ b/pkgs/development/python-modules/pluggy/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "pluggy";
-  version = "1.5.0";
+  version = "1.6.0";
 
   disabled = pythonOlder "3.8";
 
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "pytest-dev";
     repo = "pluggy";
     tag = version;
-    hash = "sha256-f0DxyZZk6RoYtOEXLACcsOn2B+Hot4U4g5Ogr/hKmOE=";
+    hash = "sha256-pkQjPJuSASWmzwzp9H/UTJBQDr2r2RiofxpF135lAgc=";
   };
 
   build-system = [ setuptools-scm ];
