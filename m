From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_python3Packages.homf:_1.0.0_=E2=86=92_1.1.1?=
Date: Thu, 08 Aug 2024 11:27:44 +0000
Message-ID: <333211.patch.f9fbeb4d0d8c@nixpkgs.nixlore.dev>
In-Reply-To: <333211@nixpkgs.nixlore.dev>
References: <333211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333211/commits/f9fbeb4d0d8c193ae570ea6f0597acca9ffd0ccc
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.1.0 wasn't released, due to a CI/CD pipeline bug.
---
 pkgs/development/python-modules/homf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/homf/default.nix b/pkgs/development/python-modules/homf/default.nix
index 2e411eedc7e8..62185521fa61 100644
--- a/pkgs/development/python-modules/homf/default.nix
+++ b/pkgs/development/python-modules/homf/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "homf";
-  version = "1.0.0";
+  version = "1.1.1";
   pyproject = true;
   disabled = pythonOlder "3.8";
 
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "duckinator";
     repo = "homf";
     rev = "refs/tags/v${version}";
-    hash = "sha256-PU5VjBIVSMupTBh/qvVuZSFWpBbJOylCR02lONn9/qw=";
+    hash = "sha256-fDH6uJ2d/Jsnuudv+Qlv1tr3slxOJWh7b4smGS32n9A=";
   };
 
   build-system = [ hatchling ];
