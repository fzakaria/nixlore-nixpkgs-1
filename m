From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pysmi: 1.5.0 -> 1.5.4
Date: Thu, 17 Oct 2024 21:53:40 +0000
Message-ID: <349396.patch.79e27211a61a@nixpkgs.nixlore.dev>
In-Reply-To: <349396@nixpkgs.nixlore.dev>
References: <349396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349396/commits/79e27211a61a9b6aff12f8cc894e11ace9baa741
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lextudio/pysmi/compare/refs/tags/v1.5.0...v1.5.4

Changelog: https://github.com/lextudio/pysmi/blob/v1.5.4/CHANGES.rst
---
 pkgs/development/python-modules/pysmi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysmi/default.nix b/pkgs/development/python-modules/pysmi/default.nix
index 69aac0ffc10f..c1284b2c793e 100644
--- a/pkgs/development/python-modules/pysmi/default.nix
+++ b/pkgs/development/python-modules/pysmi/default.nix
@@ -13,7 +13,7 @@
 }:
 
 buildPythonPackage rec {
-  version = "1.5.0";
+  version = "1.5.4";
   pname = "pysmi";
   pyproject = true;
 
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "lextudio";
     repo = "pysmi";
     rev = "refs/tags/v${version}";
-    hash = "sha256-9yAsseMI50RhVeyFvuTo/pN9ftrvvUWYCacy2v3VVT8=";
+    hash = "sha256-QKxUV2QTaGkCQmWTS8GBeaXKsKTIsrDVZFwidTqLdh0=";
   };
 
   build-system = [ poetry-core ];
