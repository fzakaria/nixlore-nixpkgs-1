From: "misilelaboratory" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packges.psutil: 6.1.1 -> 7.0.0
Date: Thu, 20 Feb 2025 15:35:20 +0000
Message-ID: <383677.patch.63f8e78edae4@nixpkgs.nixlore.dev>
In-Reply-To: <383677@nixpkgs.nixlore.dev>
References: <383677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383677/commits/63f8e78edae48ce4259dd3fad58b2acc4cc4577f
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: misilelaboratory <misileminecord@gmail.com>
---
 pkgs/development/python-modules/psutil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
index 0292027a607b..0ab7c5104417 100644
--- a/pkgs/development/python-modules/psutil/default.nix
+++ b/pkgs/development/python-modules/psutil/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "psutil";
-  version = "6.1.1";
+  version = "7.0.0";
   pyproject = true;
 
   inherit stdenv;
@@ -22,7 +22,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-z4SWcowY8tC0UZjwaJW+UvNmEXEXRrfzDEZLQitQ4vU=";
+    hash = "sha256-e+nD66OL7Mtkleozr9mCpEB0t48oxDSh9RzAf9MVxFY=";
   };
 
   postPatch = ''
