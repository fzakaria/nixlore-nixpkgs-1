From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.keras: 3.6.0 -> 3.7.0
Date: Wed, 27 Nov 2024 14:23:49 +0000
Message-ID: <359590.patch.5272ff110fec@nixpkgs.nixlore.dev>
In-Reply-To: <359590@nixpkgs.nixlore.dev>
References: <359590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359590/commits/5272ff110fec7505fead5678dcbfbf08cfed7ad7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/keras-team/keras/compare/refs/tags/v3.6.0...v3.7.0

Changelog: https://github.com/keras-team/keras/releases/tag/v3.7.0
---
 pkgs/development/python-modules/keras/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index adb0c89e3b94..f28d2025af97 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -8,9 +8,7 @@
 
   # dependencies
   absl-py,
-  dm-tree,
   h5py,
-  markdown-it-py,
   ml-dtypes,
   namex,
   numpy,
@@ -24,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "keras";
-  version = "3.6.0";
+  version = "3.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "keras-team";
     repo = "keras";
     rev = "refs/tags/v${version}";
-    hash = "sha256-zbeGa4g2psAofYAVuM7BNWI2gI21e739N5ZtxVfnVUg=";
+    hash = "sha256-qidY1OmlOYPKVoxryx1bEukA7IS6rPV4jqlnuf3y39w=";
   };
 
   build-system = [
@@ -40,9 +38,7 @@ buildPythonPackage rec {
 
   dependencies = [
     absl-py
-    dm-tree
     h5py
-    markdown-it-py
     ml-dtypes
     namex
     numpy
