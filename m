From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.types-greenlet: 3.1.0.20241221 -> 3.1.0.20250318
Date: Fri, 28 Mar 2025 17:54:01 +0000
Message-ID: <394063.patch.8c2dcc2fe59b@nixpkgs.nixlore.dev>
In-Reply-To: <394063@nixpkgs.nixlore.dev>
References: <394063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394063/commits/8c2dcc2fe59b8617e5b3fc566d153d695481ba9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-greenlet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-greenlet/default.nix b/pkgs/development/python-modules/types-greenlet/default.nix
index b5cf7e5d0a4a..9889c2d58c33 100644
--- a/pkgs/development/python-modules/types-greenlet/default.nix
+++ b/pkgs/development/python-modules/types-greenlet/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "types-greenlet";
-  version = "3.1.0.20241221";
+  version = "3.1.0.20250318";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_greenlet";
     inherit version;
-    hash = "sha256-e89X9T4QNsmsuULqh793bDmZXmM1ekUCVB7r5dsLWJc=";
+    hash = "sha256-Xmn/8OqYY2PFnF3IA8x/Cgf5FYdc+yl7xzvsrOe1rUA=";
   };
 
   build-system = [ setuptools ];
