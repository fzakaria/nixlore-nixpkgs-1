From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llm-llama-server: fix meta.description
Date: Mon, 07 Jul 2025 05:09:09 +0000
Message-ID: <423105.patch.36f08359064e@nixpkgs.nixlore.dev>
In-Reply-To: <423105@nixpkgs.nixlore.dev>
References: <423105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423105/commits/36f08359064e78cf9f9c4461ea36939c899dcfc5
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm-llama-server/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/llm-llama-server/default.nix b/pkgs/development/python-modules/llm-llama-server/default.nix
index cb0887020d41..4ea9f73c5a97 100644
--- a/pkgs/development/python-modules/llm-llama-server/default.nix
+++ b/pkgs/development/python-modules/llm-llama-server/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage rec {
   passthru.tests = llm.mkPluginTest llm-llama-server;
 
   meta = {
-    description = "LLM plugin providing access to Mistral models using the Mistral API";
+    description = "LLM plugin for interacting with llama-server models";
     homepage = "https://github.com/simonw/llm-llama-server";
     changelog = "https://github.com/simonw/llm-llama-server/releases/tag/${version}/CHANGELOG.md";
     license = lib.licenses.asl20;
