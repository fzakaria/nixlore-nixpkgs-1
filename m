From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pyprobables: 0.6.0 -> 0.6.1
Date: Mon, 23 Dec 2024 08:06:13 +0000
Message-ID: <367577.patch.21242dac6f78@nixpkgs.nixlore.dev>
In-Reply-To: <367577@nixpkgs.nixlore.dev>
References: <367577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367577/commits/21242dac6f7891e32b4024a3716cfb09ed79eea2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/barrust/pyprobables/compare/refs/tags/v0.6.0...v0.6.1

Changelog: https://github.com/barrust/pyprobables/blob/0.6.1/CHANGELOG.md
---
 pkgs/development/python-modules/pyprobables/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyprobables/default.nix b/pkgs/development/python-modules/pyprobables/default.nix
index 03a4fbd9567c..6fe0fd4eb0c5 100644
--- a/pkgs/development/python-modules/pyprobables/default.nix
+++ b/pkgs/development/python-modules/pyprobables/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "pyprobables";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "barrust";
     repo = "pyprobables";
     rev = "refs/tags/v${version}";
-    hash = "sha256-maikrZlBzhv35zPXmKqdJzAz6eZDmluLUvkOkaPTCDU=";
+    hash = "sha256-yJUYGfy+d+Xfk1DUDvBeWk0EcNPuW4DcUHx3G3jzEdc=";
   };
 
   nativeBuildInputs = [ setuptools ];
