From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.langchain-community: 0.3.24 -> 0.3.25
Date: Sat, 14 Jun 2025 18:37:42 +0000
Message-ID: <416755.patch.3e6a3bc5de65@nixpkgs.nixlore.dev>
In-Reply-To: <416755@nixpkgs.nixlore.dev>
References: <416755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416755/commits/3e6a3bc5de65104efd058c05b6e0656a5b12d4a6
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/langchain-ai/langchain-community/releases/tag/libs%2Fcommunity%2Fv0.3.25

diff: https://github.com/langchain-ai/langchain-community/compare/libs/community/v0.3.24...libs/community/v0.3.25
---
 .../python-modules/langchain-community/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix
index 001c32f03975..9b0b2dd9d9eb 100644
--- a/pkgs/development/python-modules/langchain-community/default.nix
+++ b/pkgs/development/python-modules/langchain-community/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-community";
-  version = "0.3.24";
+  version = "0.3.25";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain-community";
     tag = "libs/community/v${version}";
-    hash = "sha256-4Rcczuz7tCb10HPvO15n48DBKjVBLXNPdRfD4lRKNGk=";
+    hash = "sha256-mAh5vq6Yi+ey9Yai0Hx2tHGE7OhVV98EuJfyhxrN9Fk=";
   };
 
   sourceRoot = "${src.name}/libs/community";
