From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.photutils: 2.0.2 -> 2.1.0
Date: Fri, 10 Jan 2025 08:16:05 +0000
Message-ID: <372591.patch.b2a69e584ce6@nixpkgs.nixlore.dev>
In-Reply-To: <372591@nixpkgs.nixlore.dev>
References: <372591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372591/commits/b2a69e584ce6311dddd3d0feffbcbdca83ac9c83
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/astropy/photutils/compare/refs/tags/2.0.2...2.1.0

Changelog: https://github.com/astropy/photutils/blob/2.1.0/CHANGES.rst
---
 pkgs/development/python-modules/photutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/photutils/default.nix b/pkgs/development/python-modules/photutils/default.nix
index cf17a0d479ef..1f22a29c9925 100644
--- a/pkgs/development/python-modules/photutils/default.nix
+++ b/pkgs/development/python-modules/photutils/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "photutils";
-  version = "2.0.2";
+  version = "2.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     owner = "astropy";
     repo = "photutils";
     tag = version;
-    hash = "sha256-gXtC6O8rXBBa8VMuqxshnJieAahv3bCY2C1BXNmJxb4=";
+    hash = "sha256-p1MQgIYmiTekKV6oNKql/dnp5CAahXzecrTl25tz1g0=";
   };
 
   build-system = [
