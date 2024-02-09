From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/31] python311Packages.zigpy: 0.60.2 -> 0.62.3
Date: Fri, 09 Feb 2024 12:49:14 +0000
Message-ID: <287480.patch.f91aee1fe3d1@nixpkgs.nixlore.dev>
In-Reply-To: <287480@nixpkgs.nixlore.dev>
References: <287480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287480/commits/f91aee1fe3d1b5c7380502505b899ba9d7f55f23
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zigpy/zigpy/compare/refs/tags/0.60.2...0.62.3

Changelog: https://github.com/zigpy/zigpy/releases/tag/0.60.3
           https://github.com/zigpy/zigpy/releases/tag/0.60.4
           https://github.com/zigpy/zigpy/releases/tag/0.60.5
           https://github.com/zigpy/zigpy/releases/tag/0.60.6
           https://github.com/zigpy/zigpy/releases/tag/0.60.7
           https://github.com/zigpy/zigpy/releases/tag/0.61.0
           https://github.com/zigpy/zigpy/releases/tag/0.62.0
           https://github.com/zigpy/zigpy/releases/tag/0.62.1
           https://github.com/zigpy/zigpy/releases/tag/0.62.2
           https://github.com/zigpy/zigpy/releases/tag/0.62.3
---
 pkgs/development/python-modules/zigpy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy/default.nix b/pkgs/development/python-modules/zigpy/default.nix
index c3f1c2b5d43e..9038d29222d5 100644
--- a/pkgs/development/python-modules/zigpy/default.nix
+++ b/pkgs/development/python-modules/zigpy/default.nix
@@ -18,8 +18,8 @@
 
 buildPythonPackage rec {
   pname = "zigpy";
-  version = "0.60.2";
-  format = "pyproject";
+  version = "0.62.3";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "zigpy";
     repo = "zigpy";
     rev = "refs/tags/${version}";
-    hash = "sha256-3hYgb2uvyFQmtfdVKBorGhTgVt/Dq1roXTu7xvE7SHY=";
+    hash = "sha256-LMcyYDUH/jGrDW8sjrT9kHdIWQ20fOOcOJRhUpKMGi8=";
   };
 
   postPatch = ''
