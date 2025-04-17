From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.minari: 0.5.2 -> 0.5.3
Date: Thu, 17 Apr 2025 09:13:03 +0000
Message-ID: <399425.patch.757d8b299c16@nixpkgs.nixlore.dev>
In-Reply-To: <399425@nixpkgs.nixlore.dev>
References: <399425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399425/commits/757d8b299c16036c099edf51623901d38f9bfb03
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Farama-Foundation/Minari/compare/refs/tags/v0.5.2...refs/tags/v0.5.3

Changelog: https://github.com/Farama-Foundation/Minari/releases/tag/v0.5.3
---
 pkgs/development/python-modules/minari/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/minari/default.nix b/pkgs/development/python-modules/minari/default.nix
index ff929ad47ded..a3236605d711 100644
--- a/pkgs/development/python-modules/minari/default.nix
+++ b/pkgs/development/python-modules/minari/default.nix
@@ -22,6 +22,7 @@
   huggingface-hub,
   mktestdocs,
   pytest,
+  scikit-image,
 
   # tests
   jaxlib,
@@ -30,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "minari";
-  version = "0.5.2";
+  version = "0.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Farama-Foundation";
     repo = "Minari";
     tag = "v${version}";
-    hash = "sha256-7iIM1WGQRmhUh8idP/vtLnAbBncK6ezMyTvSAKW/9FE=";
+    hash = "sha256-LvJwp2dZdGPazJPWQtrk+v7zaPjOlomBu5j9avVdCcA=";
   };
 
   build-system = [
@@ -69,6 +70,7 @@ buildPythonPackage rec {
       # gymnasium-robotics
       mktestdocs
       pytest
+      scikit-image
     ];
   };
 
