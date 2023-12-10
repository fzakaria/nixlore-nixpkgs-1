From: "paretoOptimalDev" <pareto.optimal@mailfence.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] add paretoOptimalDev as maintainer for llama-index
Date: Sun, 10 Dec 2023 02:37:27 +0000
Message-ID: <273251.patch.bc29e107b92e@nixpkgs.nixlore.dev>
In-Reply-To: <273251@nixpkgs.nixlore.dev>
References: <273251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273251/commits/bc29e107b92e533ec6e30c10cbce85917d3d614b
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-index/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/llama-index/default.nix b/pkgs/development/python-modules/llama-index/default.nix
index 811cd167d9a8..2fd80c3b4516 100644
--- a/pkgs/development/python-modules/llama-index/default.nix
+++ b/pkgs/development/python-modules/llama-index/default.nix
@@ -58,7 +58,7 @@ buildPythonPackage rec {
     description = "LlamaIndex (formerly GPT Index) is a data framework for your LLM applications ";
     homepage = "https://github.com/run-llama/llama_index";
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ paretoOptimalDev ];
   };
 
 }
