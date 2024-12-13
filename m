From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.llama-cpp-python: 0.3.2 -> 0.3.5-metal
Date: Fri, 13 Dec 2024 09:41:36 +0000
Message-ID: <364853.patch.b41fbd66d4bf@nixpkgs.nixlore.dev>
In-Reply-To: <364853@nixpkgs.nixlore.dev>
References: <364853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364853/commits/b41fbd66d4bf3778c6e4004e845cb34ca2f77bde
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-cpp-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
index b50fbf7ae3b1..778e56f261c3 100644
--- a/pkgs/development/python-modules/llama-cpp-python/default.nix
+++ b/pkgs/development/python-modules/llama-cpp-python/default.nix
@@ -38,14 +38,14 @@
 }:
 buildPythonPackage rec {
   pname = "llama-cpp-python";
-  version = "0.3.2";
+  version = "0.3.5-metal";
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
