From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.dask: 2024.8.0 -> 2024.8.1
Date: Sat, 17 Aug 2024 15:18:24 +0000
Message-ID: <335396.patch.5736a4996d4f@nixpkgs.nixlore.dev>
In-Reply-To: <335396@nixpkgs.nixlore.dev>
References: <335396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335396/commits/5736a4996d4f5c63d8bc06d4d76dd268b0e7885c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dask/dask/compare/refs/tags/2024.8.0...2024.8.1

Changelog: https://docs.dask.org/en/latest/changelog.html
---
 pkgs/development/python-modules/dask/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
index 69d4f119b6eb..0aa358b334af 100644
--- a/pkgs/development/python-modules/dask/default.nix
+++ b/pkgs/development/python-modules/dask/default.nix
@@ -40,16 +40,16 @@
 let
   self = buildPythonPackage rec {
     pname = "dask";
-    version = "2024.8.0";
+    version = "2024.8.1";
     pyproject = true;
 
-    disabled = pythonOlder "3.9";
+    disabled = pythonOlder "3.10";
 
     src = fetchFromGitHub {
       owner = "dask";
       repo = "dask";
       rev = "refs/tags/${version}";
-      hash = "sha256-u8rkay2c4gr3IVShGD6z0FfHkIiUvQwDpl8U6B0JsEM=";
+      hash = "sha256-ztB5T8VFc1WoQB7lWQlonAyq7duqft9OE5FYvmjZd48=";
     };
 
     build-system = [ setuptools ];
