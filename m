From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.python-roborock: 0.35.4 -> 0.36.0
Date: Fri, 03 Nov 2023 21:56:44 +0000
Message-ID: <265321.patch.1f607c36fcdc@nixpkgs.nixlore.dev>
In-Reply-To: <265321@nixpkgs.nixlore.dev>
References: <265321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265321/commits/1f607c36fcdcd6084f605288b75a72d8222eadae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/humbertogontijo/python-roborock/compare/refs/tags/v0.35.4...v0.36.0

Changelog: https://github.com/humbertogontijo/python-roborock/blob/v0.36.0/CHANGELOG.md
---
 pkgs/development/python-modules/python-roborock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-roborock/default.nix b/pkgs/development/python-modules/python-roborock/default.nix
index eba7d86946ca..dd9ae045ea41 100644
--- a/pkgs/development/python-modules/python-roborock/default.nix
+++ b/pkgs/development/python-modules/python-roborock/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "python-roborock";
-  version = "0.35.4";
+  version = "0.36.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.10";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "humbertogontijo";
     repo = "python-roborock";
     rev = "refs/tags/v${version}";
-    hash = "sha256-KWOxyUe/vX503OBz+fwIPjypOPwb9MJZDig+DZCnvTE=";
+    hash = "sha256-uMSlxUFKCdY8+gKZ6mf7DfCZa3K/WMOKps9wtUpWPE0=";
   };
 
   postPatch = ''
