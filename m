From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pysmb: 1.2.10 -> 1.2.11
Date: Wed, 02 Apr 2025 08:36:24 +0000
Message-ID: <395418.patch.da68f6378702@nixpkgs.nixlore.dev>
In-Reply-To: <395418@nixpkgs.nixlore.dev>
References: <395418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395418/commits/da68f63787024a0241e04b762b7f176162ee0eec
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/miketeo/pysmb/releases/tag/pysmb-1.2.11
---
 pkgs/development/python-modules/pysmb/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pysmb/default.nix b/pkgs/development/python-modules/pysmb/default.nix
index 3a4bd48c49b9..db2ea0b39592 100644
--- a/pkgs/development/python-modules/pysmb/default.nix
+++ b/pkgs/development/python-modules/pysmb/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pysmb";
-  version = "1.2.10";
+  version = "1.2.11";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "miketeo";
     repo = "pysmb";
     tag = "pysmb-${version}";
-    hash = "sha256-Zid6KGNr7BBuyHaxdXkhRC/Ug93HmVXKMtreFf+M7OE=";
+    hash = "sha256-V5RSEHtAi8TaKlrSGc1EQbm1ty6mUonfZ3iME6fDwY8=";
   };
 
   build-system = [ setuptools ];
@@ -39,9 +39,9 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
+    description = "Experimental SMB/CIFS library to support file sharing between Windows and Linux machines";
+    homepage = "https://pysmb.readthedocs.io/";
     changelog = "https://github.com/miketeo/pysmb/releases/tag/pysmb-${version}";
-    description = "Experimental SMB/CIFS library written in Python to support file sharing between Windows and Linux machines";
-    homepage = "https://miketeo.net/wp/index.php/projects/pysmb";
     license = licenses.zlib;
     maintainers = with maintainers; [ kamadorueda ];
   };
