From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.numpy-stl: 3.1.1 -> 3.1.2
Date: Fri, 18 Oct 2024 19:07:15 +0000
Message-ID: <349599.patch.d1fb047a9c42@nixpkgs.nixlore.dev>
In-Reply-To: <349599@nixpkgs.nixlore.dev>
References: <349599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349599/commits/d1fb047a9c420202d001ac98522d2f246f74c01f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/wolph/numpy-stl/releases/tag/v3.1.2
---
 pkgs/development/python-modules/numpy-stl/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/numpy-stl/default.nix b/pkgs/development/python-modules/numpy-stl/default.nix
index ef46c1724e03..bf7bac7f9950 100644
--- a/pkgs/development/python-modules/numpy-stl/default.nix
+++ b/pkgs/development/python-modules/numpy-stl/default.nix
@@ -12,14 +12,15 @@
 
 buildPythonPackage rec {
   pname = "numpy-stl";
-  version = "3.1.1";
+  version = "3.1.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-947qYsgJOL9T6pFPpbbJL0SPDqtWCeDlpzfd4DlAQzQ=";
+    pname = "numpy_stl";
+    inherit version;
+    hash = "sha256-crRpUN+jZC3xx7hzz6eKVIUzckuQdHjFZ9tC/fV+49I=";
   };
 
   build-system = [ setuptools ];
