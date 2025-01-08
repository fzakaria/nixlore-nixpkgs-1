From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sqlfmt: 0.23.3 -> 0.24.0
Date: Wed, 08 Jan 2025 19:05:02 +0000
Message-ID: <372206.patch.be2f72cd3e10@nixpkgs.nixlore.dev>
In-Reply-To: <372206@nixpkgs.nixlore.dev>
References: <372206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372206/commits/be2f72cd3e10ce658cd58dda93fbdea44627845a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlfmt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlfmt/default.nix b/pkgs/development/python-modules/sqlfmt/default.nix
index 157f66b1bd66..58aa1729148a 100644
--- a/pkgs/development/python-modules/sqlfmt/default.nix
+++ b/pkgs/development/python-modules/sqlfmt/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "sqlfmt";
-  version = "0.23.3";
+  version = "0.24.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "tconbeer";
     repo = "sqlfmt";
     tag = "v${version}";
-    hash = "sha256-kbluj29P1HwTaCYv1Myslak9s8FFm2e/eHdGgi3H4i0=";
+    hash = "sha256-8TPuFxcZ6ENiPyzSDJPneqvOkPkuFlTYHvbuM842j30=";
   };
 
   pythonRelaxDeps = [ "platformdirs" ];
