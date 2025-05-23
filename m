From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfripper: 1.17.1 -> 1.17.2
Date: Fri, 23 May 2025 20:18:26 +0000
Message-ID: <410302.patch.79d9be981031@nixpkgs.nixlore.dev>
In-Reply-To: <410302@nixpkgs.nixlore.dev>
References: <410302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410302/commits/79d9be9810314eca39cd4062191fb331058c291c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Skyscanner/cfripper/compare/refs/tags/v1.17.1...refs/tags/v1.17.2

Changelog: https://github.com/Skyscanner/cfripper/releases/tag/v1.17.2
---
 pkgs/by-name/cf/cfripper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cf/cfripper/package.nix b/pkgs/by-name/cf/cfripper/package.nix
index 2f9958f05417..c2c3c6681c09 100644
--- a/pkgs/by-name/cf/cfripper/package.nix
+++ b/pkgs/by-name/cf/cfripper/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "cfripper";
-  version = "1.17.1";
+  version = "1.17.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Skyscanner";
     repo = "cfripper";
     tag = "v${version}";
-    hash = "sha256-qAsIm1mcvMQshKActmFZuxgH3Yyzvw6m7e8DklG1AQ4=";
+    hash = "sha256-HhgOpjqWtnwx9u6EsDr/ba0g3lAmEi/slXQnBqu3h3Y=";
   };
 
   pythonRelaxDeps = [
