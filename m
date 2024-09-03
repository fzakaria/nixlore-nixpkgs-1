From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.aioshelly: 11.4.1 -> 11.4.2
Date: Tue, 03 Sep 2024 23:28:59 +0000
Message-ID: <339365.patch.57d72fb55410@nixpkgs.nixlore.dev>
In-Reply-To: <339365@nixpkgs.nixlore.dev>
References: <339365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339365/commits/57d72fb55410914df620f12b2ff6c164d034b6f2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/aioshelly/compare/refs/tags/11.4.1...11.4.2

Changelog: https://github.com/home-assistant-libs/aioshelly/releases/tag/11.4.2
---
 pkgs/development/python-modules/aioshelly/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aioshelly/default.nix b/pkgs/development/python-modules/aioshelly/default.nix
index daaacb35c0e2..3fc93a90da08 100644
--- a/pkgs/development/python-modules/aioshelly/default.nix
+++ b/pkgs/development/python-modules/aioshelly/default.nix
@@ -13,16 +13,16 @@
 
 buildPythonPackage rec {
   pname = "aioshelly";
-  version = "11.4.1";
+  version = "11.4.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aioshelly";
     rev = "refs/tags/${version}";
-    hash = "sha256-qT5THlz1bd222NnY9EyJ9d0IX3CmXwUKvBntsl/yV90=";
+    hash = "sha256-aJA+iE8cyUPrL2n72N8/HI8//h0qR6k/hgD34vpwI+0=";
   };
 
   build-system = [ setuptools ];
