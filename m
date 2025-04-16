From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.python-homewizard-energy: 8.3.2 -> 9.0.0
Date: Wed, 16 Apr 2025 08:26:22 +0000
Message-ID: <399128.patch.5f36b0f999c8@nixpkgs.nixlore.dev>
In-Reply-To: <399128@nixpkgs.nixlore.dev>
References: <399128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399128/commits/5f36b0f999c84e929878818d22aaca6f69220c49
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DCSBL/python-homewizard-energy/compare/refs/tags/v8.3.2...refs/tags/v9.0.0

Changelog: https://github.com/homewizard/python-homewizard-energy/releases/tag/v9.0.0
---
 .../python-modules/python-homewizard-energy/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-homewizard-energy/default.nix b/pkgs/development/python-modules/python-homewizard-energy/default.nix
index 6a66f9fcfaec..8e4c8d989b01 100644
--- a/pkgs/development/python-modules/python-homewizard-energy/default.nix
+++ b/pkgs/development/python-modules/python-homewizard-energy/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "python-homewizard-energy";
-  version = "8.3.2";
+  version = "9.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "DCSBL";
     repo = "python-homewizard-energy";
     tag = "v${version}";
-    hash = "sha256-koc82UHwr3TJZAzSX878fEbyRu8vddDLNpNelbnTr/8=";
+    hash = "sha256-usRuYMEvZCBxss6E9t4OK9DC0XcJXqftOiYsrsBtSZ8=";
   };
 
   postPatch = ''
