From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytensor: set version to 2.25.5
Date: Thu, 17 Oct 2024 15:48:19 +0000
Message-ID: <349310.patch.76d85375cb16@nixpkgs.nixlore.dev>
In-Reply-To: <349310@nixpkgs.nixlore.dev>
References: <349310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349310/commits/76d85375cb1642f9525fbcc75b83ea6f5755470e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no sign of 2.25.6.
Maybe it has been completely removed upstream or, more likely, a mistake
was made when updating the package in nixpkgs.
---
 pkgs/development/python-modules/pytensor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index 8d227fe1103e..21dd73ae2524 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "pytensor";
-  version = "2.25.6";
+  version = "2.25.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymc-devs";
     repo = "pytensor";
     rev = "refs/tags/rel-${version}";
-    hash = "sha256-6emtX0tNqVqKyKXnwxvAwCyM3TRJ2MNClPNg0tVxBU8=";
+    hash = "sha256-tEIDuMAY+rMBqzHLnhbSqOoWzjIbZKCWWMx/uej2pOU=";
   };
 
   pythonRelaxDeps = [
