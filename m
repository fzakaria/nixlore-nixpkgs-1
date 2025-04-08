From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.huggingface-hub: 0.29.3 -> 0.30.2
Date: Tue, 08 Apr 2025 13:28:24 +0000
Message-ID: <397089.patch.33a6a3451b26@nixpkgs.nixlore.dev>
In-Reply-To: <397089@nixpkgs.nixlore.dev>
References: <397089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397089/commits/33a6a3451b268378b3fd3cff4a5d276c6afae7e3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/huggingface_hub/compare/refs/tags/v0.29.3...refs/tags/v0.30.2

Changelog: https://github.com/huggingface/huggingface_hub/releases/tag/v0.30.2
---
 pkgs/development/python-modules/huggingface-hub/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/huggingface-hub/default.nix b/pkgs/development/python-modules/huggingface-hub/default.nix
index 33d2245a9806..923405a61efc 100644
--- a/pkgs/development/python-modules/huggingface-hub/default.nix
+++ b/pkgs/development/python-modules/huggingface-hub/default.nix
@@ -39,14 +39,14 @@
 
 buildPythonPackage rec {
   pname = "huggingface-hub";
-  version = "0.29.3";
+  version = "0.30.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "huggingface_hub";
     tag = "v${version}";
-    hash = "sha256-zUI5awSEKJ4PuSdtRRe0XJCpr3KLLfI7R+dafUuzfRU=";
+    hash = "sha256-6nE6iKIC6ymI+NMOw/xQT4l5nshDyPdGI0YhqK7tQRE=";
   };
 
   build-system = [ setuptools ];
@@ -93,7 +93,7 @@ buildPythonPackage rec {
       keras
     ];
     hf_xet = [
-      # hf-xet
+      # hf-xet (unpackaged)
     ];
   };
 
