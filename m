From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.openai: 1.59.3 -> 1.59.8
Date: Fri, 17 Jan 2025 18:49:28 +0000
Message-ID: <374610.patch.62c0c8be160f@nixpkgs.nixlore.dev>
In-Reply-To: <374610@nixpkgs.nixlore.dev>
References: <374610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374610/commits/62c0c8be160fe30408f6dc6b1a82f764ea88dbd6
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openai/openai-python/compare/refs/tags/v1.59.3...v1.59.8

Changelog: https://github.com/openai/openai-python/blob/v1.59.8/CHANGELOG.md
---
 pkgs/development/python-modules/openai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
index 51cf9021c22c..53312c5fc25c 100644
--- a/pkgs/development/python-modules/openai/default.nix
+++ b/pkgs/development/python-modules/openai/default.nix
@@ -37,7 +37,7 @@
 
 buildPythonPackage rec {
   pname = "openai";
-  version = "1.59.3";
+  version = "1.59.8";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     owner = "openai";
     repo = "openai-python";
     tag = "v${version}";
-    hash = "sha256-gMykGfNgpTlh8LiFXL2p5ECSpeYCfS0LTsgHIzT1c1I=";
+    hash = "sha256-0NiueCUB5w4H1B5cXSyoO641DGB2J2rF2vGwPQSJJPM=";
   };
 
   build-system = [
