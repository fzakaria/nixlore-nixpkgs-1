From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.langchain-core: 0.3.35 -> 0.3.41
Date: Thu, 06 Mar 2025 23:03:06 +0000
Message-ID: <387753.patch.5652bd244331@nixpkgs.nixlore.dev>
In-Reply-To: <387753@nixpkgs.nixlore.dev>
References: <387753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387753/commits/5652bd24433159e57a657657ac2047c8f145e371
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/langchain-ai/langchain/compare/refs/tags/langchain-core==0.3.35...langchain-core==0.3.41

Changelog: https://github.com/langchain-ai/langchain/releases/tag/v0.3.41
---
 pkgs/development/python-modules/langchain-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
index ef6e79ac0220..4f715f1666c1 100644
--- a/pkgs/development/python-modules/langchain-core/default.nix
+++ b/pkgs/development/python-modules/langchain-core/default.nix
@@ -35,14 +35,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-core";
-  version = "0.3.35";
+  version = "0.3.41";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-core==${version}";
-    hash = "sha256-bwNSeXQJsfbc4c8mSd0GtlVsQ/HRilNiyP6XLcEzL20=";
+    hash = "sha256-KtDmXNA+h5saaczf6aj6o4iCtdJHmWhn7KjOa34kwf0=";
   };
 
   sourceRoot = "${src.name}/libs/core";
