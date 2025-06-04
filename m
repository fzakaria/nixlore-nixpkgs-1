From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.seedir: 0.5.0 -> 0.5.1
Date: Wed, 04 Jun 2025 22:04:33 +0000
Message-ID: <414074.patch.1d717d180a3d@nixpkgs.nixlore.dev>
In-Reply-To: <414074@nixpkgs.nixlore.dev>
References: <414074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414074/commits/1d717d180a3df6ca463c171f48ded69dd37b6074
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/earnestt1234/seedir/compare/refs/tags/v0.5.0...refs/tags/v0.5.1

Changelog: https://github.com/earnestt1234/seedir/releases/tag/v0.5.1
---
 pkgs/development/python-modules/seedir/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/seedir/default.nix b/pkgs/development/python-modules/seedir/default.nix
index 5a2891df8e07..ea29422911f8 100644
--- a/pkgs/development/python-modules/seedir/default.nix
+++ b/pkgs/development/python-modules/seedir/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "seedir";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "earnestt1234";
     repo = "seedir";
     tag = "v${version}";
-    hash = "sha256-ilL2KKN5sJclVcStO/kZoacsPoMgcFW1/8M/PQjxw/U=";
+    hash = "sha256-o2CUK00WdoYyLqbDlh+wa30Q23ZkWZC+RvGDCSiCwH4=";
   };
 
   build-system = [ setuptools ];
