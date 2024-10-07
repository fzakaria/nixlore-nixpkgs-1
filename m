From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] python312Packages.aio-geojson-client: 0.20 -> 0.21
Date: Mon, 07 Oct 2024 07:32:24 +0000
Message-ID: <347032.patch.bbec47518263@nixpkgs.nixlore.dev>
In-Reply-To: <347032@nixpkgs.nixlore.dev>
References: <347032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347032/commits/bbec4751826325cba268f10cb5c0e1565e44bce4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/exxamalte/python-aio-geojson-client/compare/refs/tags/v0.20...v0.21

Changelog: https://github.com/exxamalte/python-aio-geojson-client/blob/v0.21/CHANGELOG.md
---
 .../development/python-modules/aio-geojson-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aio-geojson-client/default.nix b/pkgs/development/python-modules/aio-geojson-client/default.nix
index 4034699d2d29..ae8915723a3d 100644
--- a/pkgs/development/python-modules/aio-geojson-client/default.nix
+++ b/pkgs/development/python-modules/aio-geojson-client/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "aio-geojson-client";
-  version = "0.20";
+  version = "0.21";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "exxamalte";
     repo = "python-aio-geojson-client";
     rev = "refs/tags/v${version}";
-    hash = "sha256-GASjsOCZ4lSK0+VtIuVxFNxjMCbHkUGy/KSBtGLSaXw=";
+    hash = "sha256-zHgqsl278XBr2X8oQOsnIQxfyYuB5G8NLcTNy4oerUI=";
   };
 
   __darwinAllowLocalNetworking = true;
