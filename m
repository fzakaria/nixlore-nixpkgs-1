From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.jinja2-git: 1.3.0 -> 1.4.0
Date: Mon, 15 Jul 2024 03:42:38 +0000
Message-ID: <327247.patch.b4dffa969808@nixpkgs.nixlore.dev>
In-Reply-To: <327247@nixpkgs.nixlore.dev>
References: <327247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327247/commits/b4dffa96980829e794ac98dbce64372c3bd83dde
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jinja2-git/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jinja2-git/default.nix b/pkgs/development/python-modules/jinja2-git/default.nix
index 3623ea1c3b2d..e5827aff6408 100644
--- a/pkgs/development/python-modules/jinja2-git/default.nix
+++ b/pkgs/development/python-modules/jinja2-git/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "jinja2-git";
-  version = "1.3.0";
+  version = "1.4.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "wemake-services";
     repo = "jinja2-git";
     rev = "refs/tags/${version}";
-    hash = "sha256-XuN2L3/HLcZ/WPWiCtufDOmkxj+q4I6IOgjrGQHfNLk=";
+    hash = "sha256-ZcKRLHcZ/rpiUyYK4ifDJaZriN+YyRF1RKCjIKum98U=";
   };
 
   nativeBuildInputs = [ poetry-core ];
