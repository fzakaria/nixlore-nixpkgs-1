From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyworld: 0.3.4 -> 0.3.5
Date: Wed, 29 Jan 2025 12:24:56 +0000
Message-ID: <377739.patch.5dce3f0a1f40@nixpkgs.nixlore.dev>
In-Reply-To: <377739@nixpkgs.nixlore.dev>
References: <377739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377739/commits/5dce3f0a1f400a44986f1971275eddc64e8f3264
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyworld/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyworld/default.nix b/pkgs/development/python-modules/pyworld/default.nix
index 76addd25795e..a809f5043b99 100644
--- a/pkgs/development/python-modules/pyworld/default.nix
+++ b/pkgs/development/python-modules/pyworld/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "pyworld";
-  version = "0.3.4";
+  version = "0.3.5";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-EGxw7np9jJukiNgCLyAzcGkppA8CZCVrjofaWquYMDo=";
+    hash = "sha256-G5PlPN22eg5PqjTWz5GaxsZi/rHIwO2QHXG1las5aqM=";
   };
 
   nativeBuildInputs = [ cython ];
