From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.publicsuffixlist: 1.0.2.20250319 -> 1.0.2.20250328
Date: Sat, 29 Mar 2025 08:50:43 +0000
Message-ID: <394226.patch.0e8c5a49a283@nixpkgs.nixlore.dev>
In-Reply-To: <394226@nixpkgs.nixlore.dev>
References: <394226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394226/commits/0e8c5a49a283bb38151c280852d28c8663f02cb5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.0.2.20250328-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index c863b5010542..935bb059f553 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "publicsuffixlist";
-  version = "1.0.2.20250319";
+  version = "1.0.2.20250328";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-OBBkjnDzMGKiwLb1Mnkcw/0IwaeJyoSSQh3YVuF1aRo=";
+    hash = "sha256-5vpjDAhEduILh8d7jnHHDkuwJ18JT7Y0VvoQYDr/qpI=";
   };
 
   build-system = [ setuptools ];
