From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.llama-cpp-python: 0.3.2 -> 0.3.5
Date: Fri, 13 Dec 2024 21:59:02 +0000
Message-ID: <365035.patch.1a05611c75a8@nixpkgs.nixlore.dev>
In-Reply-To: <365035@nixpkgs.nixlore.dev>
References: <365035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365035/commits/1a05611c75a855b19ef959ae259189da26dcb55a
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/abetlen/llama-cpp-python/compare/v0.3.2...v0.3.5
---
 pkgs/development/python-modules/llama-cpp-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
index b50fbf7ae3b1..56907ada323b 100644
--- a/pkgs/development/python-modules/llama-cpp-python/default.nix
+++ b/pkgs/development/python-modules/llama-cpp-python/default.nix
@@ -38,14 +38,14 @@
 }:
 buildPythonPackage rec {
   pname = "llama-cpp-python";
-  version = "0.3.2";
+  version = "0.3.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "abetlen";
     repo = "llama-cpp-python";
     tag = "v${version}";
-    hash = "sha256-RtM5acaflUkPOZ/VS3afcMLbsnu6z7D8nXqpN8SR7v8=";
+    hash = "sha256-+LBq+rCqOsvGnhTL1UoCcAwvDt8Zo9hlaa4KibFFDag=";
     fetchSubmodules = true;
   };
   # src = /home/gaetan/llama-cpp-python;
