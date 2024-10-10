From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.torchmetrics: 1.4.2 -> 1.4.3
Date: Thu, 10 Oct 2024 12:17:10 +0000
Message-ID: <347723.patch.3b991a93ad1a@nixpkgs.nixlore.dev>
In-Reply-To: <347723@nixpkgs.nixlore.dev>
References: <347723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347723/commits/3b991a93ad1a9023aa02f92fb873188fb4b48550
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Lightning-AI/torchmetrics/compare/refs/tags/v1.4.2...v1.4.3

Changelog: https://github.com/Lightning-AI/torchmetrics/releases/tag/v1.4.3
---
 pkgs/development/python-modules/torchmetrics/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/torchmetrics/default.nix b/pkgs/development/python-modules/torchmetrics/default.nix
index cf08a09e552a..52f905878ae0 100644
--- a/pkgs/development/python-modules/torchmetrics/default.nix
+++ b/pkgs/development/python-modules/torchmetrics/default.nix
@@ -12,7 +12,7 @@
   # buildInputs
   torch,
 
-  # checks
+  # tests
   cloudpickle,
   psutil,
   pytestCheckHook,
@@ -28,7 +28,7 @@
 
 let
   pname = "torchmetrics";
-  version = "1.4.2";
+  version = "1.4.3";
 in
 buildPythonPackage {
   inherit pname version;
@@ -38,7 +38,7 @@ buildPythonPackage {
     owner = "Lightning-AI";
     repo = "torchmetrics";
     rev = "refs/tags/v${version}";
-    hash = "sha256-YieIz99QFnuW3hTtNFgxhkNnSXGsTG2qqYhRCyvZo7Q=";
+    hash = "sha256-527cHPFdFw/JajHe7Kkz7+zl4EfePaLx77I2OTjjxaA=";
   };
 
   dependencies = [
