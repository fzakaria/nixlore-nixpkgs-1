From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sqlfmt: 0.23.2 -> 0.23.3
Date: Wed, 13 Nov 2024 05:50:48 +0000
Message-ID: <355589.patch.2f097593e7c4@nixpkgs.nixlore.dev>
In-Reply-To: <355589@nixpkgs.nixlore.dev>
References: <355589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355589/commits/2f097593e7c43fa4bd92b8abb20a0bb5e965671c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlfmt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlfmt/default.nix b/pkgs/development/python-modules/sqlfmt/default.nix
index 37f23ca89ee7..6b35dbcfc44f 100644
--- a/pkgs/development/python-modules/sqlfmt/default.nix
+++ b/pkgs/development/python-modules/sqlfmt/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "sqlfmt";
-  version = "0.23.2";
+  version = "0.23.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tconbeer";
     repo = "sqlfmt";
     rev = "refs/tags/v${version}";
-    hash = "sha256-g2ycfpsBFMh16pYVzCmde0mhQhhvAhH25i3LJTcG7Ac=";
+    hash = "sha256-kbluj29P1HwTaCYv1Myslak9s8FFm2e/eHdGgi3H4i0=";
   };
 
   build-system = [
