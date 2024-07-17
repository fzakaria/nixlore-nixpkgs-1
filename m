From: "jkachmar" <git@jkachmar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add jkachmar as a maintainer
Date: Wed, 17 Jul 2024 03:26:20 +0000
Message-ID: <327800.patch.3b0fd8372b10@nixpkgs.nixlore.dev>
In-Reply-To: <327800@nixpkgs.nixlore.dev>
References: <327800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327800/commits/3b0fd8372b10b6f982eebfb1416de742ee5e13d9
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                          | 5 +++++
 pkgs/development/python-modules/llm-claude-3/default.nix | 3 +--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3bcf22eb0a1c..17baa80a41df 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9470,6 +9470,11 @@
     githubId = 9866621;
     name = "Jack";
   };
+  jkachmar = {
+    github = "jkachmar";
+    githubId = 8461423;
+    name = "jkachmar";
+  };
   jkarlson = {
     email = "jekarlson@gmail.com";
     github = "ethorsoe";
diff --git a/pkgs/development/python-modules/llm-claude-3/default.nix b/pkgs/development/python-modules/llm-claude-3/default.nix
index b69b218e2969..07902b414938 100644
--- a/pkgs/development/python-modules/llm-claude-3/default.nix
+++ b/pkgs/development/python-modules/llm-claude-3/default.nix
@@ -43,7 +43,6 @@ buildPythonPackage rec {
     description = "LLM plugin for interacting with the Claude 3 family of models";
     homepage = "https://github.com/simonw/llm-claude-3";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ jkachmar ];
   };
 }
-
