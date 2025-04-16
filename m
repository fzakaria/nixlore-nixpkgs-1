From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.python-homewizard-energy: 8.3.3 -> 9.1.1
Date: Wed, 16 Apr 2025 08:26:24 +0000
Message-ID: <399128.patch.dcd064d9e222@nixpkgs.nixlore.dev>
In-Reply-To: <399128@nixpkgs.nixlore.dev>
References: <399128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399128/commits/dcd064d9e22287d5ab59b4f3216bd7c982afcb10
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DCSBL/python-homewizard-energy/compare/refs/tags/v8.3.3...refs/tags/v9.1.1

Changelog: https://github.com/homewizard/python-homewizard-energy/releases/tag/v9.1.1
---
 .../python-modules/python-homewizard-energy/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-homewizard-energy/default.nix b/pkgs/development/python-modules/python-homewizard-energy/default.nix
index 8bb3b058a487..c58e5640117e 100644
--- a/pkgs/development/python-modules/python-homewizard-energy/default.nix
+++ b/pkgs/development/python-modules/python-homewizard-energy/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "python-homewizard-energy";
-  version = "8.3.3";
+  version = "9.1.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "DCSBL";
     repo = "python-homewizard-energy";
     tag = "v${version}";
-    hash = "sha256-2ZoRWWobWy97rnM9JJv70mCEyqRTWe2CDVRw7ZcArRo=";
+    hash = "sha256-BJCWYxw2FY43VgjeTEzsMp3gs2OQQC60Cew4wZWUf8w=";
   };
 
   postPatch = ''
