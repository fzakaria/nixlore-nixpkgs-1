From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.tololib: 1.2.0 -> 1.2.2
Date: Wed, 05 Feb 2025 08:06:41 +0000
Message-ID: <379523.patch.3371595e1f0f@nixpkgs.nixlore.dev>
In-Reply-To: <379523@nixpkgs.nixlore.dev>
References: <379523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379523/commits/3371595e1f0f1afaa472031a260fdd846a52daa3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/MatthiasLohr/tololib/-/compare/refs/tags/v1.2.0...v1.2.2

Changelog: https://gitlab.com/MatthiasLohr/tololib/-/blob/v1.2.2/CHANGELOG.md
---
 pkgs/development/python-modules/tololib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tololib/default.nix b/pkgs/development/python-modules/tololib/default.nix
index 9344f14dd0e8..12800e4ad355 100644
--- a/pkgs/development/python-modules/tololib/default.nix
+++ b/pkgs/development/python-modules/tololib/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "tololib";
-  version = "1.2.0";
+  version = "1.2.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "MatthiasLohr";
     repo = "tololib";
     rev = "refs/tags/v${version}";
-    hash = "sha256-CVibq5dgjjXW4Fxs3doBmUyXMMbtGfN9fLgNtuTqqiA=";
+    hash = "sha256-dfyc96VcauERv2E5I6nOIXAHbmTHiRLqS+0XH0GB5HM=";
   };
 
   build-system = [ setuptools-scm ];
