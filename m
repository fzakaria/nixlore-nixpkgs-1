From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python312Packages.angrop: 9.2.10 -> 9.2.11
Date: Wed, 23 Oct 2024 19:36:45 +0000
Message-ID: <350763.patch.61cc7eaffdf0@nixpkgs.nixlore.dev>
In-Reply-To: <350763@nixpkgs.nixlore.dev>
References: <350763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350763/commits/61cc7eaffdf01369639b7c0b678ea9987237163a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/angr/angrop/compare/refs/tags/v9.2.10...v9.2.11
---
 pkgs/development/python-modules/angrop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/angrop/default.nix b/pkgs/development/python-modules/angrop/default.nix
index d822f66800d5..02cb4798f5e3 100644
--- a/pkgs/development/python-modules/angrop/default.nix
+++ b/pkgs/development/python-modules/angrop/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "angrop";
-  version = "9.2.10";
+  version = "9.2.11";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "angr";
     repo = "angrop";
     rev = "refs/tags/v${version}";
-    hash = "sha256-+epX+tCSv5Kit4lncDNtjokehCSl+tO7rbi3L+RrI+E=";
+    hash = "sha256-wL6H4UqBqOHMQU91q0uJrgeS/wVvIbinpF9IBtli3Ig=";
   };
 
   build-system = [ setuptools ];
