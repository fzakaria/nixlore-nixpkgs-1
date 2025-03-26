From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.langchain-tests: 0.3.13 -> 0.3.16
Date: Wed, 26 Mar 2025 11:23:09 +0000
Message-ID: <393374.patch.7d30bf564079@nixpkgs.nixlore.dev>
In-Reply-To: <393374@nixpkgs.nixlore.dev>
References: <393374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393374/commits/7d30bf5640795172caf25012b9e0c6bc34705bae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-tests/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-tests/default.nix b/pkgs/development/python-modules/langchain-tests/default.nix
index b4f9ee35cca7..bdfb6809b2c1 100644
--- a/pkgs/development/python-modules/langchain-tests/default.nix
+++ b/pkgs/development/python-modules/langchain-tests/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-tests";
-  version = "0.3.13";
+  version = "0.3.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-tests==${version}";
-    hash = "sha256-N209wUGdlHkOZynhSSE+ZHylL7cK+8H3PfZIG/wvMd0=";
+    hash = "sha256-l8yxpOU7DLPrSv5EkzXk0WPPnjmxR3xkjC1hD4Fnobs=";
   };
 
   sourceRoot = "${src.name}/libs/standard-tests";
