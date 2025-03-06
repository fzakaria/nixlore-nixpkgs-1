From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.langchain-openai: 0.3.5 -> 0.3.7
Date: Thu, 06 Mar 2025 23:03:09 +0000
Message-ID: <387753.patch.628e69b87ef1@nixpkgs.nixlore.dev>
In-Reply-To: <387753@nixpkgs.nixlore.dev>
References: <387753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387753/commits/628e69b87ef182172340da913ef0f095a9259057
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/langchain-ai/langchain/compare/refs/tags/langchain-openai==0.3.5...langchain-openai==0.3.7

Changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-openai==0.3.7
---
 pkgs/development/python-modules/langchain-openai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
index 9cbbaabf86eb..b050eec44b6c 100644
--- a/pkgs/development/python-modules/langchain-openai/default.nix
+++ b/pkgs/development/python-modules/langchain-openai/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-openai";
-  version = "0.3.5";
+  version = "0.3.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-openai==${version}";
-    hash = "sha256-we9LPZeR/eIr+4uDXbBlTm43iapC+MCB0BrbH49Uknw=";
+    hash = "sha256-ZDn8x2eC0J5X+juohKohl3WFENxZkafJAPtLj9kSiBY=";
   };
 
   sourceRoot = "${src.name}/libs/partners/openai";
