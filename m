From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.compressed-tensors: 0.9.1 -> 0.9.2
Date: Sat, 01 Mar 2025 17:00:19 +0000
Message-ID: <386146.patch.291344b3b7f1@nixpkgs.nixlore.dev>
In-Reply-To: <386146@nixpkgs.nixlore.dev>
References: <386146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386146/commits/291344b3b7f1d90b27eae46fded8aa99b921d988
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/compressed-tensors/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/compressed-tensors/default.nix b/pkgs/development/python-modules/compressed-tensors/default.nix
index 450b87278c0c..c37387e9ae76 100644
--- a/pkgs/development/python-modules/compressed-tensors/default.nix
+++ b/pkgs/development/python-modules/compressed-tensors/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "compressed-tensors";
-  version = "0.9.1";
+  version = "0.9.2";
   pyproject = true;
 
   # Release on PyPI is missing the `utils` directory, which `setup.py` wants to import
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "neuralmagic";
     repo = pname;
     tag = version;
-    hash = "sha256-AsbNFBvHxjiLl0T4JnQ5QrZdERUUYgS4iJvMRQytzN4=";
+    hash = "sha256-PxW8zseDUF0EOh7E/N8swwgFTfvkoTpp+d3ngAUpFNU=";
   };
 
   build-system = [ setuptools ];
