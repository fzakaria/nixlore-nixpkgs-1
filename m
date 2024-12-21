From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fjaraskupan: 2.3.0 -> 2.3.2
Date: Sat, 21 Dec 2024 20:47:14 +0000
Message-ID: <367210.patch.549993c7c5af@nixpkgs.nixlore.dev>
In-Reply-To: <367210@nixpkgs.nixlore.dev>
References: <367210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367210/commits/549993c7c5afe9d634d1bdd1bd28cf70abcf0092
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/elupus/fjaraskupan/compare/refs/tags/2.3.0...2.3.2

Changelog: https://github.com/elupus/fjaraskupan/releases/tag/2.3.2
---
 pkgs/development/python-modules/fjaraskupan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fjaraskupan/default.nix b/pkgs/development/python-modules/fjaraskupan/default.nix
index 0763fa17b1f5..c9b1c76df061 100644
--- a/pkgs/development/python-modules/fjaraskupan/default.nix
+++ b/pkgs/development/python-modules/fjaraskupan/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "fjaraskupan";
-  version = "2.3.0";
+  version = "2.3.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "elupus";
     repo = "fjaraskupan";
     rev = "refs/tags/${version}";
-    hash = "sha256-3jw42lsCwNkFptMNpnhtbrPIkZP/8lUCcMigzq8Hbc4=";
+    hash = "sha256-IKi2kaypwHdK9w+FZlWrreUXBgBgg4y3D8bSJhKHSYo=";
   };
 
   nativeBuildInputs = [ setuptools ];
