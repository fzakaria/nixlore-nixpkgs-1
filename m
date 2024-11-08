From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python3Packages.zigpy: 0.90.0 -> 0.91.5
Date: Fri, 08 Nov 2024 22:41:20 +0000
Message-ID: <354622.patch.62249c44ab32@nixpkgs.nixlore.dev>
In-Reply-To: <354622@nixpkgs.nixlore.dev>
References: <354622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354622/commits/62249c44ab32798d868c397f46863fda172be0d5
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zigpy/zigpy/compare/0.90.0...0.91.5

Changelog: https://github.com/zigpy/zigpy/releases/tag/0.91.5
---
 pkgs/development/python-modules/zigpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy/default.nix b/pkgs/development/python-modules/zigpy/default.nix
index d8c427ed4cda..ea68845857a4 100644
--- a/pkgs/development/python-modules/zigpy/default.nix
+++ b/pkgs/development/python-modules/zigpy/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "zigpy";
-  version = "0.90.0";
+  version = "0.91.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zigpy";
     repo = "zigpy";
     tag = version;
-    hash = "sha256-HTQ9azIXnNkNM+s7w0oerDf9+RcCO8DF9+kL9Uzevyk=";
+    hash = "sha256-nBinPaZfW04AFqtuHZ0FnIT3GS0Y5MgqSL09u1o1iCo=";
   };
 
   postPatch = ''
