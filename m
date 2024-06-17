From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.aioautomower: 2024.6.0 -> 2024.6.3
Date: Mon, 17 Jun 2024 06:54:21 +0000
Message-ID: <320460.patch.101f1610041e@nixpkgs.nixlore.dev>
In-Reply-To: <320460@nixpkgs.nixlore.dev>
References: <320460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320460/commits/101f1610041ec390bd820502a2be4396a4c82aa9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Thomas55555/aioautomower/compare/refs/tags/2024.6.0...2024.6.3

Changelog: https://github.com/Thomas55555/aioautomower/releases/tag/2024.6.3
---
 pkgs/development/python-modules/aioautomower/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioautomower/default.nix b/pkgs/development/python-modules/aioautomower/default.nix
index 55e4b41d53f5..e5b249008718 100644
--- a/pkgs/development/python-modules/aioautomower/default.nix
+++ b/pkgs/development/python-modules/aioautomower/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "aioautomower";
-  version = "2024.6.0";
+  version = "2024.6.3";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "Thomas55555";
     repo = "aioautomower";
     rev = "refs/tags/${version}";
-    hash = "sha256-yfsBKIOfHALo9CXIDKFDu9ZK+XUqmB0JTXmw7StQ6Os=";
+    hash = "sha256-uTTxl8rL0Eq1QQ+eCl6sPM7SKVCxjpRqDjHudRA+HcI=";
   };
 
   postPatch = ''
