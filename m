From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.langchain-core: 0.3.44 -> 0.3.47
Date: Sun, 23 Mar 2025 09:41:06 +0000
Message-ID: <392314.patch.0a1f81bd402a@nixpkgs.nixlore.dev>
In-Reply-To: <392314@nixpkgs.nixlore.dev>
References: <392314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392314/commits/0a1f81bd402a4721de8c5d5948cd9709d10f8281
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
index db838f33d27e..411e0ed3b329 100644
--- a/pkgs/development/python-modules/langchain-core/default.nix
+++ b/pkgs/development/python-modules/langchain-core/default.nix
@@ -35,14 +35,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-core";
-  version = "0.3.44";
+  version = "0.3.47";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-core==${version}";
-    hash = "sha256-da1G/aGWbt73E1hmaGi8jkBEF1QyemHj+qIifyU8eik=";
+    hash = "sha256-UUsT8RvBK4TJNrAwXjv/LPzHrgTEoSewUb+8pHG6Xa8=";
   };
 
   sourceRoot = "${src.name}/libs/core";
