From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] python312Packages.aio-geojson-geonetnz-volcano: 0.9 -> 0.10
Date: Mon, 07 Oct 2024 07:32:27 +0000
Message-ID: <347032.patch.08a4f79828e9@nixpkgs.nixlore.dev>
In-Reply-To: <347032@nixpkgs.nixlore.dev>
References: <347032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347032/commits/08a4f79828e9cb0b1afa644c8ef0939910af48d7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/exxamalte/python-aio-geojson-geonetnz-volcano/compare/refs/tags/v0.9...v0.10

Changelog: https://github.com/exxamalte/python-aio-geojson-geonetnz-volcano/blob/v0.10/CHANGELOG.md
---
 .../python-modules/aio-geojson-geonetnz-volcano/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aio-geojson-geonetnz-volcano/default.nix b/pkgs/development/python-modules/aio-geojson-geonetnz-volcano/default.nix
index 6050107c9acf..d8c1db3b0f44 100644
--- a/pkgs/development/python-modules/aio-geojson-geonetnz-volcano/default.nix
+++ b/pkgs/development/python-modules/aio-geojson-geonetnz-volcano/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "aio-geojson-geonetnz-volcano";
-  version = "0.9";
+  version = "0.10";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "exxamalte";
     repo = "python-aio-geojson-geonetnz-volcano";
     rev = "refs/tags/v${version}";
-    hash = "sha256-ZmGDO9EROFMlxdj5txNh719M+3l/0jRFbB2h2AyZAdI=";
+    hash = "sha256-B+jULYeel7efk7fB26zXQyS1ZCsmFVKlOkfnKWFQFJ4=";
   };
 
   nativeBuildInputs = [ setuptools ];
