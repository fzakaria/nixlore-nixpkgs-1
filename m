From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.python-homewizard-energy: 9.0.0 -> 8.3.3
Date: Wed, 16 Apr 2025 08:26:23 +0000
Message-ID: <399128.patch.787e55bc7271@nixpkgs.nixlore.dev>
In-Reply-To: <399128@nixpkgs.nixlore.dev>
References: <399128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399128/commits/787e55bc7271875cb5735fd38d187f346495f19f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DCSBL/python-homewizard-energy/compare/refs/tags/v9.0.0...refs/tags/v8.3.3

Changelog: https://github.com/homewizard/python-homewizard-energy/releases/tag/v8.3.3
---
 .../python-modules/python-homewizard-energy/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-homewizard-energy/default.nix b/pkgs/development/python-modules/python-homewizard-energy/default.nix
index 8e4c8d989b01..8bb3b058a487 100644
--- a/pkgs/development/python-modules/python-homewizard-energy/default.nix
+++ b/pkgs/development/python-modules/python-homewizard-energy/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "python-homewizard-energy";
-  version = "9.0.0";
+  version = "8.3.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "DCSBL";
     repo = "python-homewizard-energy";
     tag = "v${version}";
-    hash = "sha256-usRuYMEvZCBxss6E9t4OK9DC0XcJXqftOiYsrsBtSZ8=";
+    hash = "sha256-2ZoRWWobWy97rnM9JJv70mCEyqRTWe2CDVRw7ZcArRo=";
   };
 
   postPatch = ''
