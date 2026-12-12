From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rerun: 0.46.0 -> 0.46.1
Date: Sat, 12 Dec 2026 10:39:48 +0000
Message-ID: <601238.patch.9494f4235c88@nixpkgs.nixlore.dev>
In-Reply-To: <601238@nixpkgs.nixlore.dev>
References: <601238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601238/commits/9494f4235c88c3f06b629547b84c6fda9ab9dd57
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rerun-io/rerun/compare/0.46.0...0.46.1

Changelog: https://github.com/rerun-io/rerun/blob/0.46.1/CHANGELOG.md
---
 pkgs/by-name/re/rerun/package.nix                          | 6 +++---
 pkgs/development/python-modules/rerun-notebook/default.nix | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index b20eb7ef4c29..3bb114c0dbe9 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -43,7 +43,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rerun";
-  version = "0.46.0";
+  version = "0.46.1";
 
   __structuredAttrs = true;
 
@@ -56,7 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rerun-io";
     repo = "rerun";
     tag = finalAttrs.version;
-    hash = "sha256-mwiQymMTAyxiJ9+62UzWh4Tjlg69DWnSvEX+vPKtSA4=";
+    hash = "sha256-c9/7GxmuBBW0BO7GBG5EsknGS0cOl4O6rTL5zvIyPzo=";
   };
 
   postPatch =
@@ -76,7 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
           'f"--config={WORKSPACE_ROOT / '"'"'.cargo/config.toml'"'"'}",'
     '';
 
-  cargoHash = "sha256-loD6oTxTwK7yWpnU1siMDImckSM13Yq/iLTujfGdAFM=";
+  cargoHash = "sha256-lzypf7iF16ohHzyfgJpfvi7EP0jBGZEyrbV+S0y7Cuo=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/development/python-modules/rerun-notebook/default.nix b/pkgs/development/python-modules/rerun-notebook/default.nix
index 3abd4ee71ffb..730ed373d7df 100644
--- a/pkgs/development/python-modules/rerun-notebook/default.nix
+++ b/pkgs/development/python-modules/rerun-notebook/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     inherit (finalAttrs) version;
     format = "wheel";
     python = "py2.py3";
-    hash = "sha256-KypVfJmtGw6HtRBi83+ujZQslKngE1N29iTsShb3Qh4=";
+    hash = "sha256-/IDa2pJxOZnOU5q/v2EbF9KSh33CTUNmj8rd6OrrKPE=";
   };
 
   pythonRelaxDeps = [
