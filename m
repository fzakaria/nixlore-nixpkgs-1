From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.apispec-webframeworks: 1.1.0 -> 1.2.0
Date: Tue, 17 Sep 2024 21:02:50 +0000
Message-ID: <342639.patch.62c7101156d1@nixpkgs.nixlore.dev>
In-Reply-To: <342639@nixpkgs.nixlore.dev>
References: <342639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342639/commits/62c7101156d152a9f4fcd33deda9e463ae71313f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/marshmallow-code/apispec-webframeworks/compare/refs/tags/1.1.0...1.2.0

Changelog: https://github.com/marshmallow-code/apispec-webframeworks/blob/1.2.0/CHANGELOG.rst
---
 .../python-modules/apispec-webframeworks/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apispec-webframeworks/default.nix b/pkgs/development/python-modules/apispec-webframeworks/default.nix
index 3953083d41a6..9eda4b633fd8 100644
--- a/pkgs/development/python-modules/apispec-webframeworks/default.nix
+++ b/pkgs/development/python-modules/apispec-webframeworks/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "apispec-webframeworks";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "marshmallow-code";
     repo = "apispec-webframeworks";
     rev = "refs/tags/${version}";
-    hash = "sha256-qepiaRW36quIgxBtEHMF3HN0wO6jp2uGAHgg5fJoMUY=";
+    hash = "sha256-V4tdqcHfYRh9VoXUTPXM3SIOogJDJB14SLj5dSd7LzU=";
   };
 
   nativeBuildInputs = [ flit-core ];
