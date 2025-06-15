From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] python312Packages.jupyter-core: 5.7.2 -> 5.8.1
Date: Sun, 15 Jun 2025 06:07:08 +0000
Message-ID: <416876.patch.31704beb75dd@nixpkgs.nixlore.dev>
In-Reply-To: <416876@nixpkgs.nixlore.dev>
References: <416876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416876/commits/31704beb75ddf1ba08f6c3d00ee4ec44142aa32b
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jupyter/jupyter_core/compare/refs/tags/v5.7.2...refs/tags/v5.8.1

Changelog: https://github.com/jupyter/jupyter_core/blob/refs/tags/v5.8.1/CHANGELOG.md
---
 pkgs/development/python-modules/jupyter-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-core/default.nix b/pkgs/development/python-modules/jupyter-core/default.nix
index 9684013f350f..3241118b5d5a 100644
--- a/pkgs/development/python-modules/jupyter-core/default.nix
+++ b/pkgs/development/python-modules/jupyter-core/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "jupyter-core";
-  version = "5.7.2";
+  version = "5.8.1";
   disabled = pythonOlder "3.7";
 
   pyproject = true;
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "jupyter";
     repo = "jupyter_core";
     tag = "v${version}";
-    hash = "sha256-qu25ryZreRPHoubFJTFusGdkTPHbl/yl94g+XU5A5Mc=";
+    hash = "sha256-opTFYVDqzkjeFC+9IZXPRCoV2QCTm1ze6ldrOZN0aUc=";
   };
 
   patches = [ ./tests_respect_pythonpath.patch ];
