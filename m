From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.openwebifpy: 4.0.2 -> 4.0.3
Date: Thu, 04 Jan 2024 19:12:39 +0000
Message-ID: <278752.patch.f33474b3ac52@nixpkgs.nixlore.dev>
In-Reply-To: <278752@nixpkgs.nixlore.dev>
References: <278752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278752/commits/f33474b3ac52986cef0c554a1582603f9ca78361
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/autinerd/openwebifpy/releases/tag/4.0.3
---
 pkgs/development/python-modules/openwebifpy/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/openwebifpy/default.nix b/pkgs/development/python-modules/openwebifpy/default.nix
index ab054c3b8288..efdf26dad248 100644
--- a/pkgs/development/python-modules/openwebifpy/default.nix
+++ b/pkgs/development/python-modules/openwebifpy/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "openwebifpy";
-  version = "4.0.2";
+  version = "4.0.3";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-D2NCTn1Q3/AknmEAAOZO4d7i2mpM/kMlt94RaLmmnjM=";
+    hash = "sha256-Ec7fwpIoh1M0Pe1exUFJpZ/6vDKlrfc4qeZfwfX8JqE=";
   };
 
   nativeBuildInputs = [
@@ -37,11 +37,6 @@ buildPythonPackage rec {
     "openwebif"
   ];
 
-  disabledTests = [
-    # https://github.com/autinerd/openwebifpy/issues/1
-    "test_get_picon_name"
-  ];
-
   meta = with lib; {
     description = "Provides a python interface to interact with a device running OpenWebIf";
     homepage = "https://github.com/autinerd/openwebifpy";
