From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urllib3-future: 2.25.909 -> 2.25.910
Date: Sat, 12 Dec 2026 03:24:03 +0000
Message-ID: <601150.patch.0e38cf2a8211@nixpkgs.nixlore.dev>
In-Reply-To: <601150@nixpkgs.nixlore.dev>
References: <601150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601150/commits/0e38cf2a8211871588dce36a5a3257428ed116a6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jawah/urllib3.future/compare/2.25.909...2.25.910

Changelog: https://github.com/jawah/urllib3.future/blob/2.25.910/CHANGES.rst
---
 pkgs/development/python-modules/urllib3-future/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/urllib3-future/default.nix b/pkgs/development/python-modules/urllib3-future/default.nix
index b7423946ca55..507dcc942504 100644
--- a/pkgs/development/python-modules/urllib3-future/default.nix
+++ b/pkgs/development/python-modules/urllib3-future/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "urllib3-future";
-  version = "2.25.909";
+  version = "2.25.910";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "urllib3.future";
     tag = finalAttrs.version;
-    hash = "sha256-l1vr92vuVUWk3h4A6kPaGMR2LRuPnthumwJPIWR4mII=";
+    hash = "sha256-VBrnwXnvC2aEjF/m0UAm0oLapP+q3YN1CC32lo5FiF8=";
   };
 
   postPatch = ''
