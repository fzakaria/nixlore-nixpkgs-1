From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.langgraph-sdk: 0.1.51 -> 0.1.53
Date: Sat, 01 Mar 2025 21:48:18 +0000
Message-ID: <386226.patch.883617b00801@nixpkgs.nixlore.dev>
In-Reply-To: <386226@nixpkgs.nixlore.dev>
References: <386226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386226/commits/883617b008012fe581060ccf520b6ca8192f4838
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/langchain-ai/langgraph/compare/refs/tags/sdk==0.1.51...sdk==0.1.53

Changelog: https://github.com/langchain-ai/langgraph/releases/tag/sdk==0.1.53
---
 pkgs/development/python-modules/langgraph-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-sdk/default.nix b/pkgs/development/python-modules/langgraph-sdk/default.nix
index 71a8e443c88d..ab0c5fbb4340 100644
--- a/pkgs/development/python-modules/langgraph-sdk/default.nix
+++ b/pkgs/development/python-modules/langgraph-sdk/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "langgraph-sdk";
-  version = "0.1.51";
+  version = "0.1.53";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = "sdk==${version}";
-    hash = "sha256-BkwH9O59gG/OtnFWYEFe2WD0sIidptlkPACX9i7kCb8=";
+    hash = "sha256-Mx/36+FYZi/XNHJwlNRKE/lVo6nRTXUQwtYkq7HmBu0=";
   };
 
   sourceRoot = "${src.name}/libs/sdk-py";
