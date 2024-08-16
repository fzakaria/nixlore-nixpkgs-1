From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.msal-extensions: 1.1.0 -> 1.2.0
Date: Fri, 16 Aug 2024 21:02:04 +0000
Message-ID: <335225.patch.0bebb66dbf75@nixpkgs.nixlore.dev>
In-Reply-To: <335225@nixpkgs.nixlore.dev>
References: <335225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335225/commits/0bebb66dbf75a5c4a552aa2737c6b75e2f208495
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AzureAD/microsoft-authentication-extensions-for-python/compare/refs/tags/1.1.0...1.2.0

Changelog: https://github.com/AzureAD/microsoft-authentication-extensions-for-python/releases/tag/1.2.0
---
 pkgs/development/python-modules/msal-extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msal-extensions/default.nix b/pkgs/development/python-modules/msal-extensions/default.nix
index 7d2cfd7a7023..f4d21bfb8d8f 100644
--- a/pkgs/development/python-modules/msal-extensions/default.nix
+++ b/pkgs/development/python-modules/msal-extensions/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "msal-extensions";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "AzureAD";
     repo = "microsoft-authentication-extensions-for-python";
     rev = "refs/tags/${version}";
-    hash = "sha256-ScInTvOgFxP5mgep5FRu6YZHPTtXhrcZGFE7Wdvcm4c=";
+    hash = "sha256-javYE1XDW1yrMZ/BLqIu/pUXChlBZlACctbD2RfWuis=";
   };
 
   nativeBuildInputs = [ setuptools ];
