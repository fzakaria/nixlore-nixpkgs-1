From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python311Packages.voluptuous: 0.13.1 -> 0.14.0
Date: Mon, 13 Nov 2023 07:50:05 +0000
Message-ID: <267164.patch.deac0b5a153f@nixpkgs.nixlore.dev>
In-Reply-To: <267164@nixpkgs.nixlore.dev>
References: <267164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267164/commits/deac0b5a153ffb03921ed34355050242d9a65610
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/alecthomas/voluptuous/compare/refs/tags/0.13.1...0.14.0

Changelog: https://github.com/alecthomas/voluptuous/blob/0.14.0/CHANGELOG.md
---
 pkgs/development/python-modules/voluptuous/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/voluptuous/default.nix b/pkgs/development/python-modules/voluptuous/default.nix
index 3e9ed644ec33..2bae89092530 100644
--- a/pkgs/development/python-modules/voluptuous/default.nix
+++ b/pkgs/development/python-modules/voluptuous/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "voluptuous";
-  version = "0.13.1";
+  version = "0.14.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "alecthomas";
     repo = "voluptuous";
     rev = "refs/tags/${version}";
-    hash = "sha256-cz3Bd+/yPh+VOHxzi/W+gbDh/H5Nl/n4jvxDOirmAVk=";
+    hash = "sha256-xUVKh9IqOIiZNrGSG87KDQffcBDRMTb1hyfC1OvKK0c=";
   };
 
   nativeCheckInputs = [
