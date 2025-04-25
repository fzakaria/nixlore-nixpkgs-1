From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.hf-xet: 1.0.4 -> 1.0.5
Date: Fri, 25 Apr 2025 21:57:00 +0000
Message-ID: <401901.patch.e83460cf6054@nixpkgs.nixlore.dev>
In-Reply-To: <401901@nixpkgs.nixlore.dev>
References: <401901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401901/commits/e83460cf60545859e8d2b227b99a74479649ec7a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/xet-core/compare/refs/tags/v1.0.4...refs/tags/v1.0.5

Changelog: https://github.com/huggingface/xet-core/releases/tag/v1.0.5
---
 pkgs/development/python-modules/hf-xet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hf-xet/default.nix b/pkgs/development/python-modules/hf-xet/default.nix
index ceb5bb874e83..ebdc9c7fc423 100644
--- a/pkgs/development/python-modules/hf-xet/default.nix
+++ b/pkgs/development/python-modules/hf-xet/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "hf-xet";
-  version = "1.0.4";
+  version = "1.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "xet-core";
     tag = "v${version}";
-    hash = "sha256-V1PeTgjVrJ4FquP/LkKnd8N41mca4zNPDP3M+dPbTyA=";
+    hash = "sha256-SBL2s5+hbB7G5Qzo/nF+PXp2zuce4HKWG2cgyY41G8I=";
   };
 
   sourceRoot = "${src.name}/hf_xet";
