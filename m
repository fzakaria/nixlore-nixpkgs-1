From: =?utf-8?q?Carl_Thom=C3=A9?= <carl.thome@epidemicsound.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copier: 8.1.0 -> 8.3.0
Date: Mon, 20 Nov 2023 15:26:20 +0000
Message-ID: <268738.patch.fcf2c9b8023c@nixpkgs.nixlore.dev>
In-Reply-To: <268738@nixpkgs.nixlore.dev>
References: <268738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268738/commits/fcf2c9b8023cc87c1c707f79d2212f0027735fcb
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/copier/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/copier/default.nix b/pkgs/tools/misc/copier/default.nix
index ea8417f6da22..340b35c976bf 100644
--- a/pkgs/tools/misc/copier/default.nix
+++ b/pkgs/tools/misc/copier/default.nix
@@ -2,7 +2,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "copier";
-  version = "8.1.0";
+  version = "8.3.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
@@ -13,7 +13,7 @@ python3.pkgs.buildPythonApplication rec {
     postFetch = ''
       rm $out/tests/demo/doc/ma*ana.txt
     '';
-    hash = "sha256-PxyXlmEZ9cqZgDWcdeNznEC4F1J4NFMiwy0D7g+YZUs=";
+    hash = "sha256-d09h09V6TrATwSzFHQEMEIc5D0KnwoiyI8c3k17sXoY=";
   };
 
   POETRY_DYNAMIC_VERSIONING_BYPASS = version;
@@ -38,6 +38,7 @@ python3.pkgs.buildPythonApplication rec {
     pathspec
     plumbum
     pydantic
+    pydantic-core
     pygments
     pyyaml
     pyyaml-include
