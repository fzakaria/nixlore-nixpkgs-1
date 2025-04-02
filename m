From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pykoplenti: 1.3.0 -> 1.4.0
Date: Wed, 02 Apr 2025 19:30:53 +0000
Message-ID: <395574.patch.9608ed61ba1d@nixpkgs.nixlore.dev>
In-Reply-To: <395574@nixpkgs.nixlore.dev>
References: <395574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395574/commits/9608ed61ba1d56fb446c724f0bad94a29c7ac875
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stegm/pykoplenti/compare/refs/tags/v1.3.0...v1.4.0

Changelog: https://github.com/stegm/pykoplenti/releases/tag/v1.4.0
---
 pkgs/development/python-modules/pykoplenti/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pykoplenti/default.nix b/pkgs/development/python-modules/pykoplenti/default.nix
index dfea12e0d346..27c0e68a97a8 100644
--- a/pkgs/development/python-modules/pykoplenti/default.nix
+++ b/pkgs/development/python-modules/pykoplenti/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "pykoplenti";
-  version = "1.3.0";
+  version = "1.4.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "stegm";
     repo = "pykoplenti";
     tag = "v${version}";
-    hash = "sha256-6edlcjQvV+6q3/ytn9KR/IovduVREEQt8foE2lfsBko=";
+    hash = "sha256-vsqbjNj5x7X0VGbTq+CdZ9rPXVDypBkgaCI6MImloLo=";
   };
 
   pythonRelaxDeps = [ "pydantic" ];
