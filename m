From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-multipart: 0.0.12 -> 0.0.17
Date: Sat, 02 Nov 2024 11:58:22 +0000
Message-ID: <353099.patch.01802f333cf1@nixpkgs.nixlore.dev>
In-Reply-To: <353099@nixpkgs.nixlore.dev>
References: <353099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353099/commits/01802f333cf122b52627a86a722189a0d289aa0b
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-multipart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-multipart/default.nix b/pkgs/development/python-modules/python-multipart/default.nix
index 12b1e19f2c5b..3e640388fc78 100644
--- a/pkgs/development/python-modules/python-multipart/default.nix
+++ b/pkgs/development/python-modules/python-multipart/default.nix
@@ -18,13 +18,13 @@
 
 buildPythonPackage rec {
   pname = "python-multipart";
-  version = "0.0.12";
+  version = "0.0.17";
   pyproject = true;
 
   src = fetchPypi {
     pname = "python_multipart";
     inherit version;
-    hash = "sha256-BF4fmNcZwc4IXtf34e+djMyMAroCtVZtX3UhQQztWMs=";
+    hash = "sha256-QTMNgxyubi8ikCcE6tKCbqA40EGVMOrf8+qAF1rsVTg=";
   };
 
   nativeBuildInputs = [ hatchling ];
