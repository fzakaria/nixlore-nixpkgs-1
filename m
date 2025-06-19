From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pygls: 1.3.1 -> 2.0.0a4
Date: Thu, 19 Jun 2025 18:43:06 +0000
Message-ID: <418230.patch.493f11a0b0e8@nixpkgs.nixlore.dev>
In-Reply-To: <418230@nixpkgs.nixlore.dev>
References: <418230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418230/commits/493f11a0b0e8f926dc65f70354ea3ce89c1a62e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openlawlibrary/pygls/compare/refs/tags/v1.3.1...refs/tags/v2.0.0a4

Changelog: https://github.com/openlawlibrary/pygls/blob/2.0.0a4/CHANGELOG.md
---
 pkgs/development/python-modules/pygls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygls/default.nix b/pkgs/development/python-modules/pygls/default.nix
index 1fe85fb172f9..01e5e0b255c0 100644
--- a/pkgs/development/python-modules/pygls/default.nix
+++ b/pkgs/development/python-modules/pygls/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pygls";
-  version = "1.3.1";
+  version = "2.0.0a4";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "openlawlibrary";
     repo = "pygls";
     tag = "v${version}";
-    hash = "sha256-AvrGoQ0Be1xKZhFn9XXYJpt5w+ITbDbj6NFZpaDPKao=";
+    hash = "sha256-ySpjZn90M99XIqlvp23vAhW2KAMlmoW5OUmVflRplgs=";
   };
 
   pythonRelaxDeps = [
