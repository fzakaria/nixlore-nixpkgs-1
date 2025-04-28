From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ingredient-parser-nlp: 2.0.0 -> 2.1.0
Date: Mon, 28 Apr 2025 02:24:17 +0000
Message-ID: <402419.patch.eeaf108a100d@nixpkgs.nixlore.dev>
In-Reply-To: <402419@nixpkgs.nixlore.dev>
References: <402419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402419/commits/eeaf108a100df7c71c308eaf65d644fe77c57d23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ingredient-parser-nlp/default.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ingredient-parser-nlp/default.nix b/pkgs/development/python-modules/ingredient-parser-nlp/default.nix
index 0250a17c0212..d51c208a59b5 100644
--- a/pkgs/development/python-modules/ingredient-parser-nlp/default.nix
+++ b/pkgs/development/python-modules/ingredient-parser-nlp/default.nix
@@ -16,14 +16,14 @@
 }:
 buildPythonPackage rec {
   pname = "ingredient-parser-nlp";
-  version = "2.0.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strangetom";
     repo = "ingredient-parser";
     tag = version;
-    hash = "sha256-i14RKBcvU56pDNGxNVBvvpQ65FCbitMIfvN5eLLJCWU=";
+    hash = "sha256-VGHN1zgT6gaIrUN6JMgdCSHu652H0D6LCWI6deX12bs=";
   };
 
   build-system = [ setuptools ];
@@ -52,7 +52,7 @@ buildPythonPackage rec {
     description = "Parse structured information from recipe ingredient sentences";
     license = lib.licenses.mit;
     homepage = "https://github.com/strangetom/ingredient-parser/";
-    changelog = "https://github.com/strangetom/ingredient-parser/releases/tag/${version}";
+    changelog = "https://github.com/strangetom/ingredient-parser/releases/tag/${src.tag}";
     maintainers = with lib.maintainers; [ antonmosich ];
   };
 }
