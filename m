From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] cpplint: drop useless pytest-runner
Date: Sun, 21 Jul 2024 14:20:21 +0000
Message-ID: <328922.patch.12b31a7434ba@nixpkgs.nixlore.dev>
In-Reply-To: <328922@nixpkgs.nixlore.dev>
References: <328922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328922/commits/12b31a7434ba00e1b6db78aa5d503232be646452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/cpplint/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/cpplint/default.nix b/pkgs/development/tools/analysis/cpplint/default.nix
index d9603ca0548d..b32e1cf4e678 100644
--- a/pkgs/development/tools/analysis/cpplint/default.nix
+++ b/pkgs/development/tools/analysis/cpplint/default.nix
@@ -35,7 +35,6 @@ python3Packages.buildPythonApplication rec {
 
   nativeCheckInputs = with python3Packages; [
     pytest
-    pytest-runner
   ];
 
   checkPhase = ''
