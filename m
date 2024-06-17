From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.aioruckus: 0.34 -> 0.37
Date: Mon, 17 Jun 2024 06:37:30 +0000
Message-ID: <320455.patch.aacf332c0bd2@nixpkgs.nixlore.dev>
In-Reply-To: <320455@nixpkgs.nixlore.dev>
References: <320455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320455/commits/aacf332c0bd2e6f2aed0b2b06f41c6b4e64224a6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ms264556/aioruckus/compare/refs/tags/v0.34...v0.37
---
 pkgs/development/python-modules/aioruckus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioruckus/default.nix b/pkgs/development/python-modules/aioruckus/default.nix
index d78c56e92cc3..af9a1695c70e 100644
--- a/pkgs/development/python-modules/aioruckus/default.nix
+++ b/pkgs/development/python-modules/aioruckus/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "aioruckus";
-  version = "0.34";
+  version = "0.37";
   format = "pyproject";
 
   disabled = pythonOlder "3.10";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "ms264556";
     repo = "aioruckus";
     rev = "refs/tags/v${version}";
-    hash = "sha256-SPj1w1jAJFBsWj1+N8srAbvlh+yB3ZTT7aDcZTnmUto=";
+    hash = "sha256-uFYOTF8yfskLSwRP3TIDMSTlsCuU7BxAyYeFgohZuh4=";
   };
 
   postPatch = ''
