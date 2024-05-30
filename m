From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.fastcore: 1.5.40 -> 1.5.42
Date: Thu, 30 May 2024 05:47:01 +0000
Message-ID: <315803.patch.bb544c6502fc@nixpkgs.nixlore.dev>
In-Reply-To: <315803@nixpkgs.nixlore.dev>
References: <315803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315803/commits/bb544c6502fca3d814587d0527b55160eaa42339
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fastai/fastcore/compare/refs/tags/1.5.40...1.5.42

Changelog: https://github.com/fastai/fastcore/blob/1.5.42/CHANGELOG.md
---
 pkgs/development/python-modules/fastcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index dca4a9350146..50d008f7b741 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "fastcore";
-  version = "1.5.40";
+  version = "1.5.42";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "fastai";
     repo = "fastcore";
     rev = "refs/tags/${version}";
-    hash = "sha256-mjoE5K9A2MQnVdKUZPiHAK2hNE5qS1TRZO3vVAWpRbg=";
+    hash = "sha256-05rK1RT11ja4pNikcbSXhTG/euMeD0Xmc2Y74SJDbSQ=";
   };
 
   build-system = [ setuptools ];
