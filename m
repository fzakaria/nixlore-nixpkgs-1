From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mbake: 1.2.4 -> 1.3.1 https://github.com/EbodShojaei/bake/releases/tag/v1.2.4.post2 https://github.com/EbodShojaei/bake/releases/tag/v1.3.0 https://github.com/EbodShojaei/bake/releases/tag/v1.3.1
Date: Wed, 09 Jul 2025 19:46:55 +0000
Message-ID: <423878.patch.c1e3dac45e04@nixpkgs.nixlore.dev>
In-Reply-To: <423878@nixpkgs.nixlore.dev>
References: <423878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423878/commits/c1e3dac45e0426974049c023648150e941e0ca81
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tmp
---
 pkgs/by-name/mb/mbake/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mb/mbake/package.nix b/pkgs/by-name/mb/mbake/package.nix
index 365eb242bbd7..b74b91d03f3b 100644
--- a/pkgs/by-name/mb/mbake/package.nix
+++ b/pkgs/by-name/mb/mbake/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "mbake";
-  version = "1.2.4";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "EbodShojaei";
     repo = "bake";
     tag = "v${version}";
-    hash = "sha256-RzM3HC3lYq93mngpqNCohcPMISWQ4+Lwa1V88S0O0To=";
+    hash = "sha256-gQsie4/iUIe4g6ZH8bL33xW6CNxSg/sh429P4Xv0GjQ=";
   };
 
   build-system = [
@@ -32,7 +32,7 @@ python3Packages.buildPythonApplication rec {
   ];
   versionCheckProgramArg = "--version";
 
-  pythonImportsCheck = [ "bake" ];
+  pythonImportsCheck = [ "mbake" ];
 
   meta = {
     description = "Makefile formatter and linter";
