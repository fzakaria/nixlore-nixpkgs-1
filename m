From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.click-aliases: 1.0.3 -> 1.0.4
Date: Sun, 17 Dec 2023 21:05:14 +0000
Message-ID: <275070.patch.1d100d5c30b9@nixpkgs.nixlore.dev>
In-Reply-To: <275070@nixpkgs.nixlore.dev>
References: <275070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275070/commits/1d100d5c30b9d475b37f4b417f5c96308b9ef7dc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1cd7dcdbd0dbec9e9978c00c64a587e7bffd0495)
---
 pkgs/development/python-modules/click-aliases/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/click-aliases/default.nix b/pkgs/development/python-modules/click-aliases/default.nix
index 18a97769b3d8..f216d1290996 100644
--- a/pkgs/development/python-modules/click-aliases/default.nix
+++ b/pkgs/development/python-modules/click-aliases/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "click-aliases";
-  version = "1.0.3";
+  version = "1.0.4";
 
   pyproject = true;
 
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "click-contrib";
     repo = "click-aliases";
     rev = "v${version}";
-    hash = "sha256-HTjo6ID27W7D4MZjeAJMSy5yVd6oKg0Ed9/kDtQZ7Vw=";
+    hash = "sha256-3/O5odibSjo5inlLCvUlotphhMVLBdaND/M2f40pMyM=";
   };
 
   nativeBuildInputs = [
