From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.langchain-openai: 0.3.5 -> 0.3.7
Date: Thu, 06 Mar 2025 23:03:10 +0000
Message-ID: <387753.patch.95a0aaa84ac4@nixpkgs.nixlore.dev>
In-Reply-To: <387753@nixpkgs.nixlore.dev>
References: <387753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387753/commits/95a0aaa84ac4a6ee264398b793a8daef31b5379d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-aws/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/langchain-aws/default.nix b/pkgs/development/python-modules/langchain-aws/default.nix
index 99eed8ee5680..3fcf0d9deaa2 100644
--- a/pkgs/development/python-modules/langchain-aws/default.nix
+++ b/pkgs/development/python-modules/langchain-aws/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "langchain-aws";
-  version = "0.2.11";
+  version = "0.2.15";
   pyproject = true;
 
   src = fetchFromGitHub {
