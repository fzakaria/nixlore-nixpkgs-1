From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.dirty-equals: 0.7.1-post0 -> 0.8.0
Date: Thu, 15 Aug 2024 06:35:04 +0000
Message-ID: <334793.patch.aef0106ca656@nixpkgs.nixlore.dev>
In-Reply-To: <334793@nixpkgs.nixlore.dev>
References: <334793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334793/commits/aef0106ca65677c86036f9ff1c25b23e99d91f0b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/samuelcolvin/dirty-equals/compare/refs/tags/v0.7.1-post0...v0.8.0

Changelog: https://github.com/samuelcolvin/dirty-equals/releases/tag/v0.8.0
---
 pkgs/development/python-modules/dirty-equals/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dirty-equals/default.nix b/pkgs/development/python-modules/dirty-equals/default.nix
index aa3434a05089..7664dcad8534 100644
--- a/pkgs/development/python-modules/dirty-equals/default.nix
+++ b/pkgs/development/python-modules/dirty-equals/default.nix
@@ -13,7 +13,7 @@
 let
   dirty-equals = buildPythonPackage rec {
     pname = "dirty-equals";
-    version = "0.7.1-post0";
+    version = "0.8.0";
     format = "pyproject";
 
     disabled = pythonOlder "3.8";
@@ -22,7 +22,7 @@ let
       owner = "samuelcolvin";
       repo = pname;
       rev = "refs/tags/v${version}";
-      hash = "sha256-U6DNluthDgxzh6IOaKrN/JhX4u+ztY/jVp9IKh0iP34=";
+      hash = "sha256-DZuzZ8cLYpVdivMh+zNJKpHe+0fpxM3ulKiCpN2S6co=";
     };
 
     nativeBuildInputs = [ hatchling ];
