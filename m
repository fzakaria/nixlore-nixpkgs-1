From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.sphinx-automodapi: 0.18.0 -> 0.19.0
Date: Fri, 25 Apr 2025 18:35:57 +0000
Message-ID: <401837.patch.f138ee2ee5b2@nixpkgs.nixlore.dev>
In-Reply-To: <401837@nixpkgs.nixlore.dev>
References: <401837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401837/commits/f138ee2ee5b27e295e24d27d3d91b6f0d9d3f8a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-automodapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-automodapi/default.nix b/pkgs/development/python-modules/sphinx-automodapi/default.nix
index 4cc944113d71..fa83758747d4 100644
--- a/pkgs/development/python-modules/sphinx-automodapi/default.nix
+++ b/pkgs/development/python-modules/sphinx-automodapi/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "sphinx-automodapi";
-  version = "0.18.0";
+  version = "0.19.0";
   pyproject = true;
   disabled = pythonOlder "3.7";
 
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "astropy";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-YTaoGBYQvuUbMYe4FKmtgxcAxeesU/ruVXPOjZXGLGU=";
+    hash = "sha256-idz14x6ErHqkbAYzEpBmZFpv2lY+dJqhM2ChJys+Ed8=";
     leaveDotGit = true;
   };
 
