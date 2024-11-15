From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python312Packages.llama-index-core: 0.11.20 -> 0.11.23
Date: Fri, 15 Nov 2024 10:19:31 +0000
Message-ID: <356132.patch.5c9c26472936@nixpkgs.nixlore.dev>
In-Reply-To: <356132@nixpkgs.nixlore.dev>
References: <356132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356132/commits/5c9c26472936601fd08e4ad9392e6106c9fbb879
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/run-llama/llama_index/blob/0.11.23/CHANGELOG.md
---
 .../development/python-modules/llama-index-core/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-core/default.nix b/pkgs/development/python-modules/llama-index-core/default.nix
index be4eef72fa7e..ca094727e083 100644
--- a/pkgs/development/python-modules/llama-index-core/default.nix
+++ b/pkgs/development/python-modules/llama-index-core/default.nix
@@ -6,6 +6,7 @@
   deprecated,
   dirtyjson,
   fetchFromGitHub,
+  filetype,
   fsspec,
   jsonpath-ng,
   llamaindex-py-client,
@@ -35,7 +36,7 @@
 
 buildPythonPackage rec {
   pname = "llama-index-core";
-  version = "0.11.20";
+  version = "0.11.23";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -44,7 +45,7 @@ buildPythonPackage rec {
     owner = "run-llama";
     repo = "llama_index";
     rev = "refs/tags/v${version}";
-    hash = "sha256-r4xedtxoYv6CcxtDrgwau9LY3kOBg3jXlQm1g59L7x4=";
+    hash = "sha256-DMdU8LT1IGTHM8EsCX44MvGv+luOsKnPSI7yRR5ULPo=";
   };
 
   sourceRoot = "${src.name}/${pname}";
@@ -72,6 +73,7 @@ buildPythonPackage rec {
     dataclasses-json
     deprecated
     dirtyjson
+    filetype
     fsspec
     jsonpath-ng
     llamaindex-py-client
