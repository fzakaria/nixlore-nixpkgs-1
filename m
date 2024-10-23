From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cf-xarray: 0.9.5 -> 0.10.0
Date: Wed, 23 Oct 2024 07:51:20 +0000
Message-ID: <350659.patch.d6ee0a54fbc6@nixpkgs.nixlore.dev>
In-Reply-To: <350659@nixpkgs.nixlore.dev>
References: <350659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350659/commits/d6ee0a54fbc6a47549d6311fc490228a63792994
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xarray-contrib/cf-xarray/compare/refs/tags/v0.9.5...v0.10.0

Changelog: https://github.com/xarray-contrib/cf-xarray/releases/tag/v0.10.0
---
 pkgs/development/python-modules/cf-xarray/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cf-xarray/default.nix b/pkgs/development/python-modules/cf-xarray/default.nix
index a60f3f0e4aef..3cee465537b2 100644
--- a/pkgs/development/python-modules/cf-xarray/default.nix
+++ b/pkgs/development/python-modules/cf-xarray/default.nix
@@ -16,7 +16,7 @@
   rich,
   shapely,
 
-  # checks
+  # tests
   dask,
   pytestCheckHook,
   scipy,
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "cf-xarray";
-  version = "0.9.5";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xarray-contrib";
     repo = "cf-xarray";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Rz0E7GBaN/7zb0dqAxo0SJ4Bd+eQuOOv6x1WubIUh6A=";
+    hash = "sha256-lAVH2QGdMyU5A6QTLKujeAh8n1AkCsAtdyKQEqLahTk=";
   };
 
   build-system = [
