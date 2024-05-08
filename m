From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.hahomematic: 2024.5.4 -> 2024.5.6
Date: Wed, 08 May 2024 18:38:28 +0000
Message-ID: <310177.patch.8cfde6977640@nixpkgs.nixlore.dev>
In-Reply-To: <310177@nixpkgs.nixlore.dev>
References: <310177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310177/commits/8cfde69776401b570c16c9b324e713c67c7daa11
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/danielperna84/hahomematic/compare/refs/tags/2024.5.4...2024.5.6

Changelog: https://github.com/danielperna84/hahomematic/blob/refs/tags/2024.5.6/changelog.md
---
 pkgs/development/python-modules/hahomematic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hahomematic/default.nix b/pkgs/development/python-modules/hahomematic/default.nix
index 76e8e8ea3181..838114370798 100644
--- a/pkgs/development/python-modules/hahomematic/default.nix
+++ b/pkgs/development/python-modules/hahomematic/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "hahomematic";
-  version = "2024.5.4";
+  version = "2024.5.6";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "danielperna84";
     repo = "hahomematic";
     rev = "refs/tags/${version}";
-    hash = "sha256-pNG1R19H3fRje2pfW2hZw3zuGnElksI+Ugm6imnzK/w=";
+    hash = "sha256-1XI4MjXTEfUNTXAB266gOtsK25uDWWt/1owZI8BX8to=";
   };
 
   __darwinAllowLocalNetworking = true;
