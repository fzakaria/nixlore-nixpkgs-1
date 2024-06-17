From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.aioautomower: 2024.5.1 -> 2024.6.0
Date: Mon, 17 Jun 2024 06:54:20 +0000
Message-ID: <320460.patch.3088f9677fb9@nixpkgs.nixlore.dev>
In-Reply-To: <320460@nixpkgs.nixlore.dev>
References: <320460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320460/commits/3088f9677fb993ecd4477524566cbe3208f84e21
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Thomas55555/aioautomower/compare/refs/tags/2024.5.1...2024.6.0

Changelog: https://github.com/Thomas55555/aioautomower/releases/tag/2024.6.0
---
 pkgs/development/python-modules/aioautomower/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioautomower/default.nix b/pkgs/development/python-modules/aioautomower/default.nix
index f300758aa811..55e4b41d53f5 100644
--- a/pkgs/development/python-modules/aioautomower/default.nix
+++ b/pkgs/development/python-modules/aioautomower/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "aioautomower";
-  version = "2024.5.1";
+  version = "2024.6.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "Thomas55555";
     repo = "aioautomower";
     rev = "refs/tags/${version}";
-    hash = "sha256-SwRr8BJOchQ7qObgVkNGTkaFEx7wiB/EPedRG2csH+A=";
+    hash = "sha256-yfsBKIOfHALo9CXIDKFDu9ZK+XUqmB0JTXmw7StQ6Os=";
   };
 
   postPatch = ''
