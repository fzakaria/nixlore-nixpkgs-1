From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] spyder: 5.5.5 -> 5.5.6
Date: Tue, 27 Aug 2024 06:33:08 +0000
Message-ID: <337645.patch.246071ae1da2@nixpkgs.nixlore.dev>
In-Reply-To: <337645@nixpkgs.nixlore.dev>
References: <337645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337645/commits/246071ae1da23bafcdcf612522635c585512a88b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/spyder-ide/spyder/blob/master/CHANGELOG.md
---
 pkgs/development/python-modules/spyder/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
index eafc959eb882..b3d91997fc90 100644
--- a/pkgs/development/python-modules/spyder/default.nix
+++ b/pkgs/development/python-modules/spyder/default.nix
@@ -3,6 +3,8 @@
   buildPythonPackage,
   fetchPypi,
   pythonOlder,
+
+  # dependencies
   atomicwrites,
   chardet,
   cloudpickle,
@@ -44,14 +46,14 @@
 
 buildPythonPackage rec {
   pname = "spyder";
-  version = "5.5.5";
+  version = "5.5.6";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Y+JZO/LfWi1QzoSSV1uDI4zxLcte0HwVMNmBK0aXgd4=";
+    hash = "sha256-lYtmn0oBXFw5EFDrbv+o2EZWqL/Eel9GrbopeEnYK90=";
   };
 
   patches = [ ./dont-clear-pythonpath.patch ];
