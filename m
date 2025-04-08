From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.transformers: 4.50.3 -> 4.51.1
Date: Tue, 08 Apr 2025 13:28:25 +0000
Message-ID: <397089.patch.fbfd554f1273@nixpkgs.nixlore.dev>
In-Reply-To: <397089@nixpkgs.nixlore.dev>
References: <397089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397089/commits/fbfd554f12736815180be8de73668909ae59b49e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/transformers/compare/refs/tags/v4.50.3...refs/tags/v4.51.1

Changelog: https://github.com/huggingface/transformers/releases/tag/v4.51.1
---
 pkgs/development/python-modules/transformers/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
index c1f45a688f4b..ec0b502b711c 100644
--- a/pkgs/development/python-modules/transformers/default.nix
+++ b/pkgs/development/python-modules/transformers/default.nix
@@ -58,14 +58,14 @@
 
 buildPythonPackage rec {
   pname = "transformers";
-  version = "4.50.3";
+  version = "4.51.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "transformers";
     tag = "v${version}";
-    hash = "sha256-Qou5q7FZJJXO87lgMC5Qttfi5KJWCwuzG5icCEfgs0M=";
+    hash = "sha256-02HT0GAfEyGgqPvly7EPZX0loSeS2mJQNI87E8WbEGY=";
   };
 
   build-system = [ setuptools ];
@@ -134,6 +134,9 @@ buildPythonPackage rec {
         flax
         optax
       ];
+      hf_xet = [
+        # hf-xet (unpackaged)
+      ];
       tokenizers = [ tokenizers ];
       ftfy = [ ftfy ];
       onnxruntime = [
