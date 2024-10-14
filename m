From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python312Packages.cohere: 5.10.0 -> 5.11.0
Date: Mon, 14 Oct 2024 14:00:04 +0000
Message-ID: <348537.patch.cdc43e9a6194@nixpkgs.nixlore.dev>
In-Reply-To: <348537@nixpkgs.nixlore.dev>
References: <348537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348537/commits/cdc43e9a619483861af58cba694a0f0851f5755e
X-GitHub-Login: yuanwang-wf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cohere-ai/cohere-python/compare/refs/tags/5.10.0...5.11.0

Changelog: https://github.com/cohere-ai/cohere-python/releases/tag/5.11.0
---
 pkgs/development/python-modules/cohere/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cohere/default.nix b/pkgs/development/python-modules/cohere/default.nix
index 79fcf2764bd3..90b3423ac353 100644
--- a/pkgs/development/python-modules/cohere/default.nix
+++ b/pkgs/development/python-modules/cohere/default.nix
@@ -15,6 +15,7 @@
   pydantic,
   pydantic-core,
   requests,
+  sagemaker,
   tokenizers,
   types-requests,
   typing-extensions,
@@ -22,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "cohere";
-  version = "5.10.0";
+  version = "5.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cohere-ai";
     repo = "cohere-python";
     rev = "refs/tags/${version}";
-    hash = "sha256-9d72JWEz2L8yyZQKkdwQMgwQM3nz4yVHnmVCERaa5C8=";
+    hash = "sha256-KhONCdIGKYbIcFG+zv6uXSiX+crsmgPZUU+5NsSWaA8=";
   };
 
   build-system = [ poetry-core ];
@@ -43,6 +44,7 @@ buildPythonPackage rec {
     pydantic
     pydantic-core
     requests
+    sagemaker
     tokenizers
     types-requests
     typing-extensions
