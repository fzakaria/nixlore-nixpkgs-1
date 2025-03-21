From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.dask: 2025.2.0 -> 2025.3.0
Date: Fri, 21 Mar 2025 23:13:26 +0000
Message-ID: <391973.patch.636d3ad59ee8@nixpkgs.nixlore.dev>
In-Reply-To: <391973@nixpkgs.nixlore.dev>
References: <391973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391973/commits/636d3ad59ee808d823a480819b600583370a5a4b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dask/dask/compare/refs/tags/2025.2.0...2025.3.0

Changelog: https://docs.dask.org/en/latest/changelog.html
---
 pkgs/development/python-modules/dask/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
index bc89b8ee9ce8..a61a44afbfb2 100644
--- a/pkgs/development/python-modules/dask/default.nix
+++ b/pkgs/development/python-modules/dask/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage rec {
   pname = "dask";
-  version = "2025.2.0";
+  version = "2025.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dask";
     repo = "dask";
     tag = version;
-    hash = "sha256-PpgzlaVWKW+aLbFtDztNjBMI79pmsiS3uN8su75Rako=";
+    hash = "sha256-j25+DfWReonXKqxkX9OVHjKo+Indh13rlBE5PyGe69c=";
   };
 
   postPatch = ''
@@ -67,10 +67,10 @@ buildPythonPackage rec {
     click
     cloudpickle
     fsspec
+    importlib-metadata
     packaging
     partd
     pyyaml
-    importlib-metadata
     toolz
   ];
 
