From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.aggdraw: 1.3.18 -> 1.3.19
Date: Sun, 13 Oct 2024 14:03:04 +0000
Message-ID: <348269.patch.9ad49fbbf7b7@nixpkgs.nixlore.dev>
In-Reply-To: <348269@nixpkgs.nixlore.dev>
References: <348269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348269/commits/9ad49fbbf7b7b6705d83b3db9d49ae5dd924d7f8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytroll/aggdraw/compare/v1.3.18...v1.3.19
---
 pkgs/development/python-modules/aggdraw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aggdraw/default.nix b/pkgs/development/python-modules/aggdraw/default.nix
index 06e092b4a605..5eaa52f72676 100644
--- a/pkgs/development/python-modules/aggdraw/default.nix
+++ b/pkgs/development/python-modules/aggdraw/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "aggdraw";
-  version = "1.3.18";
+  version = "1.3.19";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "pytroll";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-dM6yLR6xsZerpqY+BMxIjrJ3fQty9CFUWhxl2zkTgRA=";
+    hash = "sha256-J9+mxlUxOoRBFdz+p8me2T93jaov5rNvKbAZ2YX/VhA=";
   };
 
   nativeBuildInputs = [
