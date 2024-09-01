From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.trimesh: 4.4.7 -> 4.4.8
Date: Sun, 01 Sep 2024 13:49:20 +0000
Message-ID: <338812.patch.df3fe1dd131d@nixpkgs.nixlore.dev>
In-Reply-To: <338812@nixpkgs.nixlore.dev>
References: <338812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338812/commits/df3fe1dd131d549b390e1ccfc9399cf2c3c38560
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mikedh/trimesh/releases/tag/4.4.8
---
 pkgs/development/python-modules/trimesh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trimesh/default.nix b/pkgs/development/python-modules/trimesh/default.nix
index f0788b6e146e..63f753014f7d 100644
--- a/pkgs/development/python-modules/trimesh/default.nix
+++ b/pkgs/development/python-modules/trimesh/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "trimesh";
-  version = "4.4.7";
+  version = "4.4.8";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-5mGccMmQBtQfF1vV4bosjD39sAwrQdZQWZF5QuL2lxo=";
+    hash = "sha256-6MHTYDLH3pozGpAUfTsZtpTd28RMgAL0ESlAGjnsH84=";
   };
 
   build-system = [ setuptools ];
