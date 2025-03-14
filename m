From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.language-tool-python: 2.8.0 -> 2.9.0
Date: Fri, 14 Mar 2025 03:28:34 +0000
Message-ID: <389717.patch.dbb0dbfe19f7@nixpkgs.nixlore.dev>
In-Reply-To: <389717@nixpkgs.nixlore.dev>
References: <389717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389717/commits/dbb0dbfe19f7e2dfd3ececa30d9fec06c237bcdf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/language-tool-python/default.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/language-tool-python/default.nix b/pkgs/development/python-modules/language-tool-python/default.nix
index 63d606a0dea1..4d5b791eabc4 100644
--- a/pkgs/development/python-modules/language-tool-python/default.nix
+++ b/pkgs/development/python-modules/language-tool-python/default.nix
@@ -6,15 +6,15 @@
 }:
 buildPythonPackage rec {
   pname = "language-tool-python";
-  version = "2.8.0";
+  version = "2.9.0";
 
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jxmorris12";
     repo = "language_tool_python";
-    tag = "${version}";
-    hash = "sha256-v82RCg2lE0/ETJTiMogrI09fZ28tq1jhzFhbC89kbTU=";
+    tag = version;
+    hash = "sha256-CiKwuCMfgU7Vo0rwbKyI++EJBuKBrN1q7alwYGKuXXQ=";
   };
 
   build-system = [ python3.pkgs.setuptools ];
@@ -32,6 +32,6 @@ buildPythonPackage rec {
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ justdeeevin ];
     platforms = lib.platforms.all;
-    changelog = "https://github.com/jxmorris12/language_tool_python/releases/tag/${version}";
+    changelog = "https://github.com/jxmorris12/language_tool_python/releases/tag/${src.tag}";
   };
 }
