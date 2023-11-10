From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.av: 10.0.0 -> 11.0.0
Date: Fri, 10 Nov 2023 08:38:38 +0000
Message-ID: <266626.patch.5060ca27fee9@nixpkgs.nixlore.dev>
In-Reply-To: <266626@nixpkgs.nixlore.dev>
References: <266626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266626/commits/5060ca27fee9aa2b448682926c8755054e68bd74
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mikeboers/PyAV/compare/refs/tags/v10.0.0...v11.0.0

Changelog: https://github.com/PyAV-Org/PyAV/blob/v11.0.0/CHANGELOG.rst
---
 pkgs/development/python-modules/av/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/av/default.nix b/pkgs/development/python-modules/av/default.nix
index 71aa615c8e63..605fb0c66df3 100644
--- a/pkgs/development/python-modules/av/default.nix
+++ b/pkgs/development/python-modules/av/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "av";
-  version = "10.0.0";
+  version = "11.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "mikeboers";
     repo = "PyAV";
     rev = "refs/tags/v${version}";
-    hash = "sha256-XcHP8RwC2iwD64Jc7SS+t9OxjFTsz3FbrnjMgJnN7Ak=";
+    hash = "sha256-pCKP+4ZmZCJcG7/Qy9H6aS4svQdgaRA9S1QVNWFYhSQ=";
   };
 
   nativeBuildInputs = [
