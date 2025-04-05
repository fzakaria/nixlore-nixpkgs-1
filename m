From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pynina: 0.3.4 -> 0.3.5
Date: Sat, 05 Apr 2025 08:17:28 +0000
Message-ID: <396252.patch.6ace10ed511d@nixpkgs.nixlore.dev>
In-Reply-To: <396252@nixpkgs.nixlore.dev>
References: <396252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396252/commits/6ace10ed511df49d805a027cf0dba907b9dd6f90
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/DeerMaximum/pynina/-/releases/0.3.5
---
 pkgs/development/python-modules/pynina/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pynina/default.nix b/pkgs/development/python-modules/pynina/default.nix
index f8b54a67d0b5..2e36657010cd 100644
--- a/pkgs/development/python-modules/pynina/default.nix
+++ b/pkgs/development/python-modules/pynina/default.nix
@@ -9,15 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pynina";
-  version = "0.3.4";
+  version = "0.3.5";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    pname = "PyNINA";
-    inherit version;
-    hash = "sha256-/BeT05dHPHfqybsly0QUbBPFFJKEr67vG1xbBfZXQuY=";
+    inherit pname version;
+    hash = "sha256-M+0gujriblTDj/qDmBnC4DlKjlZbbStsr7tep5HeNlg=";
   };
 
   pythonRelaxDeps = [ "aiohttp" ];
