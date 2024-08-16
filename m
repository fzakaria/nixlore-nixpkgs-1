From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyblu: 0.4.0 -> 0.5.2
Date: Fri, 16 Aug 2024 11:29:04 +0000
Message-ID: <335091.patch.e4f09ba9e2f1@nixpkgs.nixlore.dev>
In-Reply-To: <335091@nixpkgs.nixlore.dev>
References: <335091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335091/commits/e4f09ba9e2f16ee0670a91d2b6bcab6246026191
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/LouisChrist/pyblu/compare/refs/tags/v0.4.0...v0.5.2

Changelog: https://github.com/LouisChrist/pyblu/releases/tag/v0.5.0
           https://github.com/LouisChrist/pyblu/releases/tag/v0.5.1
           https://github.com/LouisChrist/pyblu/releases/tag/v0.5.2
---
 pkgs/development/python-modules/pyblu/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyblu/default.nix b/pkgs/development/python-modules/pyblu/default.nix
index 0060bc176438..0ffb06f06e64 100644
--- a/pkgs/development/python-modules/pyblu/default.nix
+++ b/pkgs/development/python-modules/pyblu/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pyblu";
-  version = "0.4.0";
+  version = "0.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LouisChrist";
     repo = "pyblu";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Pj0L9D5j+5koqhbpr4maa8aLGka1FghKkMEbyKi/D3E=";
+    hash = "sha256-2gpd7oDDmjUVm7bEED2ZK/27a8XUITxU0ylRfxeg/qU=";
   };
 
   build-system = [ poetry-core ];
@@ -38,6 +38,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
+    changelog = "https://github.com/LouisChrist/pyblu/releases/tag/v${version}";
     description = "BluOS API client";
     homepage = "https://github.com/LouisChrist/pyblu";
     license = lib.licenses.mit;
