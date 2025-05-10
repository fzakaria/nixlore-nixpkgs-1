From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.langgraph-sdk: fix homepage url
Date: Sat, 10 May 2025 10:44:17 +0000
Message-ID: <405860.patch.5881f5255b24@nixpkgs.nixlore.dev>
In-Reply-To: <405860@nixpkgs.nixlore.dev>
References: <405860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405860/commits/5881f5255b24e3692ff489baa6e71cb8b7121200
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langgraph-sdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/langgraph-sdk/default.nix b/pkgs/development/python-modules/langgraph-sdk/default.nix
index a8a766a41ee8..62b7731479cd 100644
--- a/pkgs/development/python-modules/langgraph-sdk/default.nix
+++ b/pkgs/development/python-modules/langgraph-sdk/default.nix
@@ -52,7 +52,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "SDK for interacting with the LangGraph Cloud REST API";
-    homepage = "https://github.com/langchain-ai/langgraphtree/main/libs/sdk-py";
+    homepage = "https://github.com/langchain-ai/langgraph/tree/main/libs/sdk-py";
     changelog = "https://github.com/langchain-ai/langgraph/releases/tag/sdk==${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sarahec ];
