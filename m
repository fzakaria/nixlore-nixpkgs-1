From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.autopep8: 2.0.4-unstable-2023-10-27 -> 2.3.1
Date: Mon, 04 Nov 2024 21:14:37 +0000
Message-ID: <353712.patch.920e5956e347@nixpkgs.nixlore.dev>
In-Reply-To: <353712@nixpkgs.nixlore.dev>
References: <353712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353712/commits/920e5956e3473f349274206c36051c8fe8b823a8
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/autopep8/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/autopep8/default.nix b/pkgs/development/python-modules/autopep8/default.nix
index 4088b131d4e3..57a377ada235 100644
--- a/pkgs/development/python-modules/autopep8/default.nix
+++ b/pkgs/development/python-modules/autopep8/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "autopep8";
-  version = "2.0.4-unstable-2023-10-27";
+  version = "2.3.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,8 +20,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "hhatto";
     repo = "autopep8";
-    rev = "af7399d90926f2fe99a71f15197a08fa197f73a1";
-    hash = "sha256-psGl9rXxTQGHyXf1VskJ/I/goVH5hRRP5bUXQdaT/8M=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-znZw9SnnVMN8XZjko11J5GK/LAk+gmRkTgPEO9+ntJ8=";
   };
 
   build-system = [ setuptools ];
