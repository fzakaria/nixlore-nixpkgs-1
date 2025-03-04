From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python313Packages.pyproj: 3.7.0 -> 3.7.1
Date: Tue, 04 Mar 2025 01:46:45 +0000
Message-ID: <386892.patch.507ce59631f9@nixpkgs.nixlore.dev>
In-Reply-To: <386892@nixpkgs.nixlore.dev>
References: <386892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386892/commits/507ce59631f98e30cbba684a94727cef6e87cc56
X-GitHub-Login: mweinelt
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
