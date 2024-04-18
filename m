From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.aiozeroconf: format with nixfmt
Date: Thu, 18 Apr 2024 15:32:16 +0000
Message-ID: <305082.patch.0e37b071387c@nixpkgs.nixlore.dev>
In-Reply-To: <305082@nixpkgs.nixlore.dev>
References: <305082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305082/commits/0e37b071387c33e8180985107340925f637b8cdf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiozeroconf/default.nix    | 25 ++++++++-----------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/aiozeroconf/default.nix b/pkgs/development/python-modules/aiozeroconf/default.nix
index 3666d17b11a5..aba0ed77c731 100644
--- a/pkgs/development/python-modules/aiozeroconf/default.nix
+++ b/pkgs/development/python-modules/aiozeroconf/default.nix
@@ -1,9 +1,10 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, netifaces
-, pythonOlder
-, setuptools
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  netifaces,
+  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -18,17 +19,11 @@ buildPythonPackage rec {
     hash = "sha256-ENupazLlOqfwHugNLEgeTZjPOYxRgznuCKHpU5unlxw=";
   };
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  dependencies = [
-    netifaces
-  ];
+  dependencies = [ netifaces ];
 
-  pythonImportsCheck = [
-    "aiozeroconf"
-  ];
+  pythonImportsCheck = [ "aiozeroconf" ];
 
   meta = with lib; {
     description = "Implementation of multicast DNS service discovery";
