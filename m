From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3Packages.lcov-cobertura: 2.0.2 -> 2.1.1
Date: Tue, 01 Apr 2025 12:02:43 +0000
Message-ID: <395156.patch.b3625fdcae19@nixpkgs.nixlore.dev>
In-Reply-To: <395156@nixpkgs.nixlore.dev>
References: <395156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395156/commits/b3625fdcae19c6b9d4dc68e4504f1029473f0827
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/lcov-cobertura/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lcov-cobertura/default.nix b/pkgs/development/python-modules/lcov-cobertura/default.nix
index d04302c6a18e..739e4e1ae74e 100644
--- a/pkgs/development/python-modules/lcov-cobertura/default.nix
+++ b/pkgs/development/python-modules/lcov-cobertura/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "lcov-cobertura";
-  version = "2.0.2";
+  version = "2.1.1";
   pyproject = true;
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     pname = "lcov_cobertura";
     inherit version;
-    hash = "sha256-xs40e/PuZ/jV0CDNZiYmo1lM8r5yfMY0qg0R+j9/E3Q=";
+    hash = "sha256-76jiZPK93rt/UCTkrOErYz2dWQSLxkdCfR4blojItY8=";
   };
 
   build-system = [ setuptools ];
