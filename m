From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.torchmetrics: 1.4.3 -> 1.6.0
Date: Fri, 29 Nov 2024 11:45:27 +0000
Message-ID: <360112.patch.1939e8bc845c@nixpkgs.nixlore.dev>
In-Reply-To: <360112@nixpkgs.nixlore.dev>
References: <360112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360112/commits/1939e8bc845c5425508fb6001e8e22361a9a8316
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchmetrics/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torchmetrics/default.nix b/pkgs/development/python-modules/torchmetrics/default.nix
index 52f905878ae0..a31ee4614ce0 100644
--- a/pkgs/development/python-modules/torchmetrics/default.nix
+++ b/pkgs/development/python-modules/torchmetrics/default.nix
@@ -28,7 +28,7 @@
 
 let
   pname = "torchmetrics";
-  version = "1.4.3";
+  version = "1.6.0";
 in
 buildPythonPackage {
   inherit pname version;
@@ -38,7 +38,7 @@ buildPythonPackage {
     owner = "Lightning-AI";
     repo = "torchmetrics";
     rev = "refs/tags/v${version}";
-    hash = "sha256-527cHPFdFw/JajHe7Kkz7+zl4EfePaLx77I2OTjjxaA=";
+    hash = "sha256-oyrJ3+Ez+MCkHdrElRWeRcM30SvpnWGG6wL8Ai9nhOY=";
   };
 
   dependencies = [
