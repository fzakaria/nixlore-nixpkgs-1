From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.formulaic: 1.0.2 -> 1.1.1
Date: Thu, 26 Dec 2024 18:12:52 +0000
Message-ID: <368387.patch.c9d70e0a7ca6@nixpkgs.nixlore.dev>
In-Reply-To: <368387@nixpkgs.nixlore.dev>
References: <368387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368387/commits/c9d70e0a7ca6beae14e86c2c2dfff57a9715a768
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/formulaic/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/formulaic/default.nix b/pkgs/development/python-modules/formulaic/default.nix
index ee149c96832c..147aa22dfdc1 100644
--- a/pkgs/development/python-modules/formulaic/default.nix
+++ b/pkgs/development/python-modules/formulaic/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "formulaic";
-  version = "1.0.2";
+  version = "1.1.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -26,8 +26,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "matthewwardrop";
     repo = "formulaic";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-1Ygu4o6RXXTnvve8XZi+QMhCjvUyMspYWTyUH3p6+dg=";
+    tag = "v${version}";
+    hash = "sha256-7vmnibL0PMZWL/unUQxN4GtLPSYKmGnhDNtE5GRDFHk=";
   };
 
   env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
