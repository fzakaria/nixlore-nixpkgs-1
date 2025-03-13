From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] python313Packages.jinja2: 3.1.5 -> 3.1.6
Date: Thu, 13 Mar 2025 18:13:02 +0000
Message-ID: <389579.patch.d7836cdfe539@nixpkgs.nixlore.dev>
In-Reply-To: <389579@nixpkgs.nixlore.dev>
References: <389579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389579/commits/d7836cdfe539981933363fe3fc661929d4570a52
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pallets/jinja/blob/3.1.6/CHANGES.rst

Fixes: CVE-2025-27516
---
 pkgs/development/python-modules/jinja2/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jinja2/default.nix b/pkgs/development/python-modules/jinja2/default.nix
index d9c5c674eb9e..ccd2577b09af 100644
--- a/pkgs/development/python-modules/jinja2/default.nix
+++ b/pkgs/development/python-modules/jinja2/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   python,
-  pythonAtLeast,
   buildPythonPackage,
   pythonOlder,
   fetchPypi,
@@ -21,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "jinja2";
-  version = "3.1.5";
+  version = "3.1.6";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-j+//jcMDTie7gNZ8Zx64qbxCTA70wIJu2/8wTM7/Q7s=";
+    hash = "sha256-ATf7BZkNNfEnWlh+mu5tVtqCH8g0kaD7g4GDvkP2bW0=";
   };
 
   postPatch = ''
