From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python312Packages.lama-index: update build-system
Date: Mon, 19 May 2025 10:07:43 +0000
Message-ID: <408669.patch.c233951d6969@nixpkgs.nixlore.dev>
In-Reply-To: <408669@nixpkgs.nixlore.dev>
References: <408669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408669/commits/c233951d6969920604848120d35865d461dfb1bc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e58d3c0f59fc93035306bdd07dc750efc6e97992)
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
