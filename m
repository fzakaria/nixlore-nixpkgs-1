From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.spacy-transformers: 1.3.8 -> 1.3.9
Date: Mon, 02 Jun 2025 23:35:54 +0000
Message-ID: <413419.patch.9117069870ff@nixpkgs.nixlore.dev>
In-Reply-To: <413419@nixpkgs.nixlore.dev>
References: <413419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413419/commits/9117069870ffe73155799b5e6cc3ad19ddfb01fa
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/explosion/spacy-transformers/compare/refs/tags/release-v1.3.8...refs/tags/release-v1.3.9

Changelog: https://github.com/explosion/spacy-transformers/releases/tag/release-v1.3.9
---
 .../development/python-modules/spacy-transformers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spacy-transformers/default.nix b/pkgs/development/python-modules/spacy-transformers/default.nix
index 8c3b63f2a738..9d52246dc59a 100644
--- a/pkgs/development/python-modules/spacy-transformers/default.nix
+++ b/pkgs/development/python-modules/spacy-transformers/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "spacy-transformers";
-  version = "1.3.8";
+  version = "1.3.9";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "explosion";
     repo = "spacy-transformers";
     tag = "release-v${version}";
-    hash = "sha256-VhFF+cbZL+sod1t4fqyVDEDdGHXqVJsOGUj81EErdMA=";
+    hash = "sha256-06M/e8/+hMVQdZfqyI3qGaZY7iznMwMtblEkFR6Sro0=";
   };
 
   build-system = [
