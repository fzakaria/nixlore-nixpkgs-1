From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.restrictedpython: 7.3 -> 7.4
Date: Wed, 09 Oct 2024 18:45:16 +0000
Message-ID: <347570.patch.9b49da622f3a@nixpkgs.nixlore.dev>
In-Reply-To: <347570@nixpkgs.nixlore.dev>
References: <347570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347570/commits/9b49da622f3a02b94f7e30e456af82907a3994b1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zopefoundation/RestrictedPython/blob/7.4/CHANGES.rst
---
 .../python-modules/restrictedpython/default.nix            | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/restrictedpython/default.nix b/pkgs/development/python-modules/restrictedpython/default.nix
index 2d85f85eb80b..0089f23077d9 100644
--- a/pkgs/development/python-modules/restrictedpython/default.nix
+++ b/pkgs/development/python-modules/restrictedpython/default.nix
@@ -11,15 +11,14 @@
 
 buildPythonPackage rec {
   pname = "restrictedpython";
-  version = "7.3";
+  version = "7.4";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    pname = "RestrictedPython";
-    inherit version;
-    hash = "sha256-iIgwTHhY/c/YbFC1hWF5c3W6QDGdK2/7XSSwi2otzWE=";
+    inherit pname version;
+    hash = "sha256-gbYpJHE9vSgJF/zq7K8hD+96Sd3fGgjIwhSjYT++tCU=";
   };
 
   build-system = [ setuptools ];
