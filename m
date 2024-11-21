From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.tololib: 1.1.0 -> 1.2.0
Date: Thu, 21 Nov 2024 08:01:54 +0000
Message-ID: <357802.patch.6a4405a5e5e3@nixpkgs.nixlore.dev>
In-Reply-To: <357802@nixpkgs.nixlore.dev>
References: <357802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357802/commits/6a4405a5e5e314e096c806e82e9317ad6d7c1fb6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/MatthiasLohr/tololib/-/compare/refs/tags/v1.1.0...v1.2.0

Changelog: https://gitlab.com/MatthiasLohr/tololib/-/blob/v1.2.0/CHANGELOG.md
---
 pkgs/development/python-modules/tololib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tololib/default.nix b/pkgs/development/python-modules/tololib/default.nix
index 9548f2d77657..9344f14dd0e8 100644
--- a/pkgs/development/python-modules/tololib/default.nix
+++ b/pkgs/development/python-modules/tololib/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "tololib";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "MatthiasLohr";
     repo = "tololib";
     rev = "refs/tags/v${version}";
-    hash = "sha256-TxWKV2nrnCxZmj6+wBDMSdJRvKV+MsPFbOyIlUJYJ3Q=";
+    hash = "sha256-CVibq5dgjjXW4Fxs3doBmUyXMMbtGfN9fLgNtuTqqiA=";
   };
 
   build-system = [ setuptools-scm ];
