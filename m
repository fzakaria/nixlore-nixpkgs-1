From: "Ksenia Portu" <ksenia.portu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Update pkgs/development/python-modules/varname/default.nix
Date: Fri, 19 Apr 2024 15:06:17 +0000
Message-ID: <305326.patch.cf72a56839e9@nixpkgs.nixlore.dev>
In-Reply-To: <305326@nixpkgs.nixlore.dev>
References: <305326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305326/commits/cf72a56839e908a3f50eb0bc514df39e19a02f74
X-GitHub-Login: ksenia-portu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>
---
 pkgs/development/python-modules/varname/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/varname/default.nix b/pkgs/development/python-modules/varname/default.nix
index 2c3a3aa37c1c..b8691a9f53f0 100644
--- a/pkgs/development/python-modules/varname/default.nix
+++ b/pkgs/development/python-modules/varname/default.nix
@@ -12,7 +12,7 @@ pythonPackages.buildPythonPackage rec {
 
   src = pythonPackages.fetchPypi {
     inherit pname version;
-    sha256 = "sha256-ZOkFICn9TUloasZEOp7RgsLBSWhuQqzvaeuqOieBG+s=";
+    hash = "sha256-ZOkFICn9TUloasZEOp7RgsLBSWhuQqzvaeuqOieBG+s=";
   };
 
   propagatedBuildInputs = with pythonPackages; [
