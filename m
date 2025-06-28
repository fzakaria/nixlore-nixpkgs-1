From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ipylab: 1.0.0 -> 1.1.0
Date: Sat, 28 Jun 2025 17:41:24 +0000
Message-ID: <420800.patch.e287baf44989@nixpkgs.nixlore.dev>
In-Reply-To: <420800@nixpkgs.nixlore.dev>
References: <420800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420800/commits/e287baf449899b724c6864243cb30c6602197109
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipylab/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ipylab/default.nix b/pkgs/development/python-modules/ipylab/default.nix
index a10fa6ff1fff..3727a1abd7cf 100644
--- a/pkgs/development/python-modules/ipylab/default.nix
+++ b/pkgs/development/python-modules/ipylab/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "ipylab";
-  version = "1.0.0";
+  version = "1.1.0";
   pyproject = true;
 
   # This needs to be fetched from Pypi, as we rely on the nodejs build to be skipped,
   # which only happens if ipylab/labextension/style.js is present.
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-xPB0Sx+W1sRgW5hqpZ68zWRFG/cclIOgGat6UsVlYXA=";
+    hash = "sha256-85hYpNnvbsuC+O/uufa1oBo6ZNTzxPKl/i1YrllN4hI=";
   };
 
   build-system = [
