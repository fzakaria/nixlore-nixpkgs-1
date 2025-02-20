From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.esphome-glyphsets: 0.1.0 -> 0.2.0
Date: Thu, 20 Feb 2025 02:18:34 +0000
Message-ID: <383537.patch.4757858b15af@nixpkgs.nixlore.dev>
In-Reply-To: <383537@nixpkgs.nixlore.dev>
References: <383537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383537/commits/4757858b15afbf1b81f75baca10289c2e5a4bef7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/esphome/esphome-glyphsets/blob/v0.2.0/CHANGELOG.md
---
 pkgs/development/python-modules/esphome-glyphsets/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/esphome-glyphsets/default.nix b/pkgs/development/python-modules/esphome-glyphsets/default.nix
index faa4c5663464..47c490861652 100644
--- a/pkgs/development/python-modules/esphome-glyphsets/default.nix
+++ b/pkgs/development/python-modules/esphome-glyphsets/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "esphome-glyphsets";
-  version = "0.1.0";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "esphome-glyphsets";
     tag = "v${version}";
-    hash = "sha256-kST2AsZRWZrVmInUNN153+FOXa/t9vbHN3hAReKQJaU=";
+    hash = "sha256-nM8omtLIWwIY6AGVqVR2/4twmMlOj21+9cSuyXzAAXY=";
     fetchSubmodules = true;
   };
 
