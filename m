From: "ruby0b" <106119328+ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dukpy: 0.4.0 -> 0.5.0
Date: Fri, 08 Nov 2024 21:12:26 +0000
Message-ID: <354595.patch.56b0b155adb4@nixpkgs.nixlore.dev>
In-Reply-To: <354595@nixpkgs.nixlore.dev>
References: <354595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354595/commits/56b0b155adb4a4cd5538536b9e23da56fb5355f2
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dukpy/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/dukpy/default.nix b/pkgs/development/python-modules/dukpy/default.nix
index 7b684658d0f7..cc5d0cf1d0f0 100644
--- a/pkgs/development/python-modules/dukpy/default.nix
+++ b/pkgs/development/python-modules/dukpy/default.nix
@@ -3,7 +3,6 @@
   fetchFromGitHub,
   buildPythonPackage,
   setuptools,
-  mutf8,
   webassets,
   pytestCheckHook,
   mock,
@@ -11,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "dukpy";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "amol-";
     repo = "dukpy";
     rev = "refs/tags/${version}";
-    hash = "sha256-8RDMz9SfBoUe7LQ9/atsZlJ/2uwLUb0hZxeYdsUOGpU=";
+    hash = "sha256-5+SdGHYBron6EwpCf5ByaK8KuqQXhvN73wQUptvgPzc=";
   };
 
   postPatch = ''
@@ -29,8 +28,6 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [ mutf8 ];
-
   optional-dependencies = {
     webassets = [ webassets ];
   };
