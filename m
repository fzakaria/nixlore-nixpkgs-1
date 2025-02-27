From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.llm-anthropic: 0.12 -> 0.14.1
Date: Thu, 27 Feb 2025 03:35:11 +0000
Message-ID: <385463.patch.ec5f05f33c0c@nixpkgs.nixlore.dev>
In-Reply-To: <385463@nixpkgs.nixlore.dev>
References: <385463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385463/commits/ec5f05f33c0cf537719b84b3396df7a77b5a394f
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/simonw/llm-anthropic/compare/0.12...0.14.1
---
 pkgs/development/python-modules/llm-anthropic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm-anthropic/default.nix b/pkgs/development/python-modules/llm-anthropic/default.nix
index d3788ffa7642..279863372c9a 100644
--- a/pkgs/development/python-modules/llm-anthropic/default.nix
+++ b/pkgs/development/python-modules/llm-anthropic/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "llm-anthropic";
-  version = "0.12";
+  version = "0.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "llm-anthropic";
     tag = version;
-    hash = "sha256-7+5j5jZBFfaaqnfjvLTI+mz1PUuG8sB5nD59UCpJuR4=";
+    hash = "sha256-tKgcag8sBJA4QWunaFyZxkZH0mtc0SS17104YuX1Kac=";
   };
 
   build-system = [
