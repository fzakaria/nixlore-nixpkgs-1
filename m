From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.questionary: 2.0.1 -> 2.1.0
Date: Tue, 31 Dec 2024 12:00:30 +0000
Message-ID: <369647.patch.925f8eb7a319@nixpkgs.nixlore.dev>
In-Reply-To: <369647@nixpkgs.nixlore.dev>
References: <369647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369647/commits/925f8eb7a31987106b38c0193e1d1f49811424e4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tmbo/questionary/compare/refs/tags/2.0.1...2.1.0

Changelog: https://github.com/tmbo/questionary/blob/refs/tags/2.1.0/docs/pages/changelog.rst
---
 pkgs/development/python-modules/questionary/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/questionary/default.nix b/pkgs/development/python-modules/questionary/default.nix
index e2e5d6495794..3fee52df74e0 100644
--- a/pkgs/development/python-modules/questionary/default.nix
+++ b/pkgs/development/python-modules/questionary/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "questionary";
-  version = "2.0.1";
+  version = "2.1.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "tmbo";
     repo = pname;
     tag = version;
-    hash = "sha256-JY0kXomgiGtOrsXfRf0756dTPVgud91teh+jW+kFNdk=";
+    hash = "sha256-HiQsOkG3oK+hnyeFjebnVASxpZhUPGBGz69JvPO43fM=";
   };
 
   nativeBuildInputs = [
