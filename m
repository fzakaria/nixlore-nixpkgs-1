From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python312Packages.llama-index: relax llama-index-multi-modal-llms-openai
Date: Wed, 05 Mar 2025 08:17:42 +0000
Message-ID: <387228.patch.9dd5d4cc68fd@nixpkgs.nixlore.dev>
In-Reply-To: <387228@nixpkgs.nixlore.dev>
References: <387228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387228/commits/9dd5d4cc68fdc7685d43bb56d3673448968b9d03
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-index/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/llama-index/default.nix b/pkgs/development/python-modules/llama-index/default.nix
index e8bc753eb273..73cbb09fdcc3 100644
--- a/pkgs/development/python-modules/llama-index/default.nix
+++ b/pkgs/development/python-modules/llama-index/default.nix
@@ -26,6 +26,7 @@ buildPythonPackage {
 
   pythonRelaxDeps = [
     "llama-index-core"
+    "llama-index-multi-modal-llms-openai"
   ];
 
   dependencies = [
