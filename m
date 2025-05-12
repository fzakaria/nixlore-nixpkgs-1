From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python312Packages.lama-index: update build-system
Date: Mon, 12 May 2025 16:45:11 +0000
Message-ID: <406499.patch.e58d3c0f59fc@nixpkgs.nixlore.dev>
In-Reply-To: <406499@nixpkgs.nixlore.dev>
References: <406499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406499/commits/e58d3c0f59fc93035306bdd07dc750efc6e97992
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-index/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index/default.nix b/pkgs/development/python-modules/llama-index/default.nix
index 73cbb09fdcc3..8bba3b0d5704 100644
--- a/pkgs/development/python-modules/llama-index/default.nix
+++ b/pkgs/development/python-modules/llama-index/default.nix
@@ -1,6 +1,6 @@
 {
   buildPythonPackage,
-  poetry-core,
+  hatchling,
   llama-index-agent-openai,
   llama-index-cli,
   llama-index-core,
@@ -22,7 +22,7 @@ buildPythonPackage {
 
   pyproject = true;
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   pythonRelaxDeps = [
     "llama-index-core"
