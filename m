From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pypiserver: 2.2.0 -> 2.3.2
Date: Sat, 07 Dec 2024 10:00:48 +0000
Message-ID: <362746.patch.cb90cde22ba6@nixpkgs.nixlore.dev>
In-Reply-To: <362746@nixpkgs.nixlore.dev>
References: <362746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362746/commits/cb90cde22ba6db17630dd151b59b78ab9e58c7a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypiserver/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pypiserver/default.nix b/pkgs/development/python-modules/pypiserver/default.nix
index 6202ae3156cf..c998ff590949 100644
--- a/pkgs/development/python-modules/pypiserver/default.nix
+++ b/pkgs/development/python-modules/pypiserver/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "pypiserver";
-  version = "2.2.0";
+  version = "2.3.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -27,8 +27,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pypiserver";
     repo = "pypiserver";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-5GJthS3kWOyWvYW+mYnIcNKD3fgSVexABZ+DpVh7qkE=";
+    tag = "v${version}";
+    hash = "sha256-ODwDYAEAqel31+kR/BE1yBfgOZOtPz3iaCLg/d6jbb4=";
   };
 
   build-system = [
