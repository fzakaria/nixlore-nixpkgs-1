From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.beartype: 0.19.0 -> 0.21.0
Date: Wed, 07 May 2025 16:42:18 +0000
Message-ID: <404974.patch.49425b0db8c7@nixpkgs.nixlore.dev>
In-Reply-To: <404974@nixpkgs.nixlore.dev>
References: <404974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404974/commits/49425b0db8c71460f462b618c31fddaaf946666b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beartype/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/beartype/default.nix b/pkgs/development/python-modules/beartype/default.nix
index 553166812192..7d177a7b25a4 100644
--- a/pkgs/development/python-modules/beartype/default.nix
+++ b/pkgs/development/python-modules/beartype/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "beartype";
-  version = "0.19.0";
+  version = "0.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "beartype";
     repo = "beartype";
     tag = "v${version}";
-    hash = "sha256-uUwqgK7K8x61J7A6S/DGLJljSKABxsbOCsFBDtsameU=";
+    hash = "sha256-oD7LS+c+mZ8W4YnAaAYxQkbUlmO8E2TPxy0PBI7Jr7A=";
   };
 
   build-system = [ hatchling ];
@@ -42,7 +42,7 @@ buildPythonPackage rec {
   meta = {
     description = "Fast runtime type checking for Python";
     homepage = "https://github.com/beartype/beartype";
-    changelog = "https://github.com/beartype/beartype/releases/tag/v${version}";
+    changelog = "https://github.com/beartype/beartype/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
