From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.distributed: 2025.7.0 -> 2025.9.1
Date: Wed, 23 Apr 2025 07:12:30 +0000
Message-ID: <401045.patch.41fb743966b0@nixpkgs.nixlore.dev>
In-Reply-To: <401045@nixpkgs.nixlore.dev>
References: <401045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401045/commits/41fb743966b00c3e07868f71d8a22c3a1c9e5d89
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dask/distributed/compare/2025.7.0...2025.9.1

Changelog: https://github.com/dask/distributed/releases/tag/2025.9.1
---
 pkgs/development/python-modules/distributed/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/distributed/default.nix b/pkgs/development/python-modules/distributed/default.nix
index db117b6a05af..48d14350fef3 100644
--- a/pkgs/development/python-modules/distributed/default.nix
+++ b/pkgs/development/python-modules/distributed/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "distributed";
-  version = "2025.7.0";
+  version = "2025.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dask";
     repo = "distributed";
     tag = version;
-    hash = "sha256-np4hCamNTbnmLdfjFeHsxEEm9XI1O0kOczDe1YjSziw=";
+    hash = "sha256-L51tDcjOgPX6d6PAOEJksX9drPw1AaEUPTlgDdHGgI8=";
   };
 
   postPatch = ''
