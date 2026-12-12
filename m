From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stackit-objectstorage: 1.9.0 -> 1.10.0
Date: Sat, 12 Dec 2026 09:51:50 +0000
Message-ID: <601224.patch.136861eeee79@nixpkgs.nixlore.dev>
In-Reply-To: <601224@nixpkgs.nixlore.dev>
References: <601224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601224/commits/136861eeee79232fcae7c84887ec8ce1cd92dbc8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/stackitcloud/stackit-sdk-python/blob/services/objectstorage/v1.10.0/services/objectstorage/CHANGELOG.md
---
 .../python-modules/stackit-objectstorage/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-objectstorage/default.nix b/pkgs/development/python-modules/stackit-objectstorage/default.nix
index e4e9b9e74f88..bf943ffb8fdf 100644
--- a/pkgs/development/python-modules/stackit-objectstorage/default.nix
+++ b/pkgs/development/python-modules/stackit-objectstorage/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "stackit-objectstorage";
-  version = "1.9.0";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "stackit_objectstorage";
     inherit (finalAttrs) version;
-    hash = "sha256-4nKH1s6GmO1GD1d5M2jUG5tBhrZW6Bjr++L5Sr2y6O8=";
+    hash = "sha256-nGzoVxbp5CA5XGPqMfcIS8WcPDZoy+vv7wDYF9h5Gmg=";
   };
 
   build-system = [ hatchling ];
