From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytest-examples: 0.0.15 -> 0.0.17
Date: Wed, 26 Mar 2025 07:14:43 +0000
Message-ID: <393316.patch.1881e3b8cb9a@nixpkgs.nixlore.dev>
In-Reply-To: <393316@nixpkgs.nixlore.dev>
References: <393316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393316/commits/1881e3b8cb9a9eabfe5f123e2ac366affa1f6a31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-examples/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-examples/default.nix b/pkgs/development/python-modules/pytest-examples/default.nix
index bc9e7136e84c..277ca7815e30 100644
--- a/pkgs/development/python-modules/pytest-examples/default.nix
+++ b/pkgs/development/python-modules/pytest-examples/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-examples";
-  version = "0.0.15";
+  version = "0.0.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pytest-examples";
     tag = "v${version}";
-    hash = "sha256-FLcvPa3vBldNINFM5hOraczrZCjSmlrEqkBj+f/sU1k=";
+    hash = "sha256-gPae04hgzUJrY0wshp25ojWrbi+7EYaWoR8wxoEJB30=";
   };
 
   build-system = [
@@ -46,7 +46,7 @@ buildPythonPackage rec {
   meta = {
     description = "Pytest plugin for testing examples in docstrings and markdown files";
     homepage = "https://github.com/pydantic/pytest-examples";
-    changelog = "https://github.com/pydantic/pytest-examples/releases/tag/v${version}";
+    changelog = "https://github.com/pydantic/pytest-examples/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
