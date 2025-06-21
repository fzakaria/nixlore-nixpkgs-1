From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.radio-beam: 0.3.8 -> 0.3.9
Date: Sat, 21 Jun 2025 16:19:48 +0000
Message-ID: <418788.patch.07bac1abbb83@nixpkgs.nixlore.dev>
In-Reply-To: <418788@nixpkgs.nixlore.dev>
References: <418788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418788/commits/07bac1abbb8305156b38e6337b27cbb96254a66a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/radio-beam/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/radio-beam/default.nix b/pkgs/development/python-modules/radio-beam/default.nix
index 54e8fb62bde7..e4ab1116273a 100644
--- a/pkgs/development/python-modules/radio-beam/default.nix
+++ b/pkgs/development/python-modules/radio-beam/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage rec {
   pname = "radio-beam";
-  version = "0.3.8";
+  version = "0.3.9";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "radio_beam"; # Tarball was uploaded with an underscore in this version
-    hash = "sha256-CE/rcYKO3Duz5zwmJ4gEuqOoO3Uy7sjwOi96HP0Y53A=";
+    hash = "sha256-m1/qe8ybJlQyE3hGM7MugWMMnAhVB3t6v0tGz42E5kQ=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
