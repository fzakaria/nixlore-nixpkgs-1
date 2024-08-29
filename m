From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyblu: 1.0.0 -> 1.0.1
Date: Thu, 29 Aug 2024 04:36:34 +0000
Message-ID: <338100.patch.c7ab6e6fcc1c@nixpkgs.nixlore.dev>
In-Reply-To: <338100@nixpkgs.nixlore.dev>
References: <338100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338100/commits/c7ab6e6fcc1c553a6ff0e4fa39a74880e368d85e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/LouisChrist/pyblu/compare/refs/tags/v1.0.0...v1.0.1

Changelog: https://github.com/LouisChrist/pyblu/releases/tag/v1.0.1
---
 pkgs/development/python-modules/pyblu/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyblu/default.nix b/pkgs/development/python-modules/pyblu/default.nix
index 74526592d833..7aa6faf27c3d 100644
--- a/pkgs/development/python-modules/pyblu/default.nix
+++ b/pkgs/development/python-modules/pyblu/default.nix
@@ -12,20 +12,18 @@
 
 buildPythonPackage rec {
   pname = "pyblu";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LouisChrist";
     repo = "pyblu";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Ue6czsgeQjqPtbKmvvU+f49gKSzXJ8Yx9EzycUTtxE0=";
+    hash = "sha256-Qe6GNzF8ffNSwqRL5QlN9x3dqwaX/YCfY/keEDwWW/8=";
   };
 
   build-system = [ poetry-core ];
 
-  pythonRelaxDeps = [ "lxml" ];
-
   dependencies = [
     aiohttp
     lxml
