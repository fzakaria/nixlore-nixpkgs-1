From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] python313Packages.nhc: 0.3.3 -> 0.3.4
Date: Tue, 21 Jan 2025 00:10:19 +0000
Message-ID: <375408.patch.766cdde85bce@nixpkgs.nixlore.dev>
In-Reply-To: <375408@nixpkgs.nixlore.dev>
References: <375408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375408/commits/766cdde85bcebfddaf063177592c1a80289020c0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vandeurenglenn/nhc/blob/v0.3.4/CHANGELOG.md
---
 pkgs/development/python-modules/nhc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nhc/default.nix b/pkgs/development/python-modules/nhc/default.nix
index 4aa5d6665e43..67e3ab73f03c 100644
--- a/pkgs/development/python-modules/nhc/default.nix
+++ b/pkgs/development/python-modules/nhc/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "nhc";
-  version = "0.3.3";
+  version = "0.3.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vandeurenglenn";
     repo = "nhc";
     tag = "v${version}";
-    hash = "sha256-s3DVdnjhRUZRG/LwKwOuZSiNtzpccBtHl/PNvux/NwQ=";
+    hash = "sha256-TSfOcSeedr0cSDHo1bqftUOZ3AeCW3Zgb80IBv3eerM=";
   };
 
   build-system = [ setuptools ];
