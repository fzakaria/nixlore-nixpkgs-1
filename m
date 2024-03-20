From: "Radik Islamov" <vizid1337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.symspellpy: 6.7.6 -> 6.7.7
Date: Wed, 20 Mar 2024 19:33:10 +0000
Message-ID: <297516.patch.0a0938a1ec66@nixpkgs.nixlore.dev>
In-Reply-To: <297516@nixpkgs.nixlore.dev>
References: <297516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297516/commits/0a0938a1ec666666ad8b0f6e959b60401aba1915
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/symspellpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/symspellpy/default.nix b/pkgs/development/python-modules/symspellpy/default.nix
index 4f5c883700df..7660214b72fd 100644
--- a/pkgs/development/python-modules/symspellpy/default.nix
+++ b/pkgs/development/python-modules/symspellpy/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "symspellpy";
-  version = "6.7.6";
+  version = "6.7.7";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -37,7 +37,7 @@ buildPythonPackage rec {
     owner = "mammothb";
     repo = "symspellpy";
     rev = "refs/tags/v${version}";
-    hash = "sha256-mxBURUAT5Jf3+c3D0h3B7gvH1srrfjwGgKkPUBTRVOU=";
+    hash = "sha256-D8xdMCy4fSff3nuS2sD2QHWk0869AlFDE+lFRvayYDQ=";
   };
 
   build-system = [
