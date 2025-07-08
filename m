From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-mongodb: 0.2.0 -> 0.2.0.dev1
Date: Tue, 08 Jul 2025 06:32:51 +0000
Message-ID: <423412.patch.598af0c4f674@nixpkgs.nixlore.dev>
In-Reply-To: <423412@nixpkgs.nixlore.dev>
References: <423412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423412/commits/598af0c4f674d97336e7d4318836cbdd77403870
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-mongodb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-mongodb/default.nix b/pkgs/development/python-modules/langchain-mongodb/default.nix
index e65e8721665f..356d40306ee3 100644
--- a/pkgs/development/python-modules/langchain-mongodb/default.nix
+++ b/pkgs/development/python-modules/langchain-mongodb/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-mongodb";
-  version = "0.2.0";
+  version = "0.2.0.dev1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-mongodb==${version}";
-    hash = "sha256-Jd9toXkS9dGtSIrJQ/5W+swV1z2BJOJKBtkyGzj3oSc=";
+    hash = "sha256-WWWOs0hg0hTWUGA7e8lkl4oUI1yVL0HJEq+wyx9YYcE=";
   };
 
   sourceRoot = "${src.name}/libs/partners/mongodb";
