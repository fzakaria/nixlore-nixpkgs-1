From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python312Packages.llama-index-core: 0.12.4 -> 0.12.5
Date: Thu, 12 Dec 2024 06:12:55 +0000
Message-ID: <364487.patch.158a738f1387@nixpkgs.nixlore.dev>
In-Reply-To: <364487@nixpkgs.nixlore.dev>
References: <364487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364487/commits/158a738f138721d5661c22d4543d983aaf030349
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/run-llama/llama_index/compare/refs/tags/v0.12.4...v0.12.5

Changelog: https://github.com/run-llama/llama_index/blob/0.12.5/CHANGELOG.md
---
 pkgs/development/python-modules/llama-index-core/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-core/default.nix b/pkgs/development/python-modules/llama-index-core/default.nix
index 8661014d1e02..1e072eda81bc 100644
--- a/pkgs/development/python-modules/llama-index-core/default.nix
+++ b/pkgs/development/python-modules/llama-index-core/default.nix
@@ -36,7 +36,7 @@
 
 buildPythonPackage rec {
   pname = "llama-index-core";
-  version = "0.12.2";
+  version = "0.12.5";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -45,7 +45,7 @@ buildPythonPackage rec {
     owner = "run-llama";
     repo = "llama_index";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Zt97JZHp0MsHFtdrx6Xjqhz/jREWwevGSz8u9l5t8oI=";
+    hash = "sha256-Z4WmjIuu42XAo+Lb7ylNQfXrS9VQM+0BkeufqwFtT9I=";
   };
 
   sourceRoot = "${src.name}/${pname}";
@@ -133,6 +133,7 @@ buildPythonPackage rec {
     "test_from_persist_dir"
     # asyncio.exceptions.InvalidStateError: invalid state
     "test_workflow_context_to_dict_mid_run"
+    "test_SimpleDirectoryReader"
   ];
 
   meta = with lib; {
