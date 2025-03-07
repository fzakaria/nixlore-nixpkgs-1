From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python313Packages.pyproj: 3.7.0 -> 3.7.1
Date: Fri, 07 Mar 2025 09:58:40 +0000
Message-ID: <387840.patch.5d741be60958@nixpkgs.nixlore.dev>
In-Reply-To: <387840@nixpkgs.nixlore.dev>
References: <387840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387840/commits/5d741be609582baa7d90cfc028f757c968359ea3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pyproj4/pyproj/blob/refs/tags/3.7.1/docs/history.rst
---
 pkgs/development/python-modules/pyproj/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyproj/default.nix b/pkgs/development/python-modules/pyproj/default.nix
index 77f863139ed5..9d7df731dfb1 100644
--- a/pkgs/development/python-modules/pyproj/default.nix
+++ b/pkgs/development/python-modules/pyproj/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "pyproj";
-  version = "3.7.0";
+  version = "3.7.1";
   format = "setuptools";
   disabled = pythonOlder "3.9";
 
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "pyproj4";
     repo = "pyproj";
     tag = version;
-    hash = "sha256-uCoWmJ0xtbJ/DHts5+9KR6d6p8vmZqDrI4RFjXQn2fM=";
+    hash = "sha256-tVzifc+Y5u9Try5FHt67rj/+zaok0JNn3M8plMqX90g=";
   };
 
   # force pyproj to use ${proj}
