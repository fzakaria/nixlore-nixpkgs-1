From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.langchain-openai: 0.2.5 -> 0.3.1
Date: Wed, 22 Jan 2025 12:28:16 +0000
Message-ID: <375812.patch.08726aea18f2@nixpkgs.nixlore.dev>
In-Reply-To: <375812@nixpkgs.nixlore.dev>
References: <375812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375812/commits/08726aea18f209b838a0b4bbc6beebf6bd52c1d0
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/langchain-ai/langchain/compare/refs/tags/langchain-openai==0.2.5...langchain-openai==0.3.1

Changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-openai==0.3.1
---
 pkgs/development/python-modules/langchain-openai/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
index 7ed9579a7bc5..ac9d3fc90f50 100644
--- a/pkgs/development/python-modules/langchain-openai/default.nix
+++ b/pkgs/development/python-modules/langchain-openai/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-openai";
-  version = "0.2.5";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-openai==${version}";
-    hash = "sha256-Gm7MAOuG+kYQ3TRTRdQXJ+HcoUz+iL9j+pTXz+zAySg=";
+    hash = "sha256-WvHSeWdBuxbfMNmfoNMzEbhJ5rirQ4JwlWUa0Tgrlrg=";
   };
 
   sourceRoot = "${src.name}/libs/partners/openai";
@@ -83,6 +83,7 @@ buildPythonPackage rec {
     "test_chat_openai_get_num_tokens"
     "test_get_num_tokens_from_messages"
     "test_get_token_ids"
+    "test_init_o1"
     "test_openai_get_num_tokens"
   ];
 
