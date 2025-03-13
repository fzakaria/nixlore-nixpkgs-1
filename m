From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.langchain-aws: 0.2.11 -> 0.2.15
Date: Thu, 13 Mar 2025 13:09:17 +0000
Message-ID: <389503.patch.c5dc16c0cb56@nixpkgs.nixlore.dev>
In-Reply-To: <389503@nixpkgs.nixlore.dev>
References: <389503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389503/commits/c5dc16c0cb56443d21299f60b421f81eef5a72ca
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
