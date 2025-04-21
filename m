From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pylsqpack: 0.3.19 -> 0.3.20
Date: Mon, 21 Apr 2025 02:12:50 +0000
Message-ID: <400447.patch.1521ec7ffe9d@nixpkgs.nixlore.dev>
In-Reply-To: <400447@nixpkgs.nixlore.dev>
References: <400447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400447/commits/1521ec7ffe9da85676e8949b607a0ac88478b894
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylsqpack/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylsqpack/default.nix b/pkgs/development/python-modules/pylsqpack/default.nix
index ec9aa62cd5eb..fd9de0a6b2cc 100644
--- a/pkgs/development/python-modules/pylsqpack/default.nix
+++ b/pkgs/development/python-modules/pylsqpack/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "pylsqpack";
-  version = "0.3.19";
+  version = "0.3.20";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Up+j49bxsO7JK0NFA8DsVRy3FAI8wXEJEfZl+raobr0=";
+    hash = "sha256-4tgSjvH0VcGYzo6tnXD4rKklM6bqUTSB8eXrVGoruDQ=";
   };
 
   build-system = [ setuptools ];
