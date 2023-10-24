From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.dask-awkward: 2023.10.0 -> 2023.10.1
Date: Tue, 24 Oct 2023 14:20:17 +0000
Message-ID: <263151.patch.078de0c332ee@nixpkgs.nixlore.dev>
In-Reply-To: <263151@nixpkgs.nixlore.dev>
References: <263151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263151/commits/078de0c332ee17735c976a7fa5084f0fd09fd266
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dask-contrib/dask-awkward/releases/tag/2023.10.1
---
 pkgs/development/python-modules/dask-awkward/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dask-awkward/default.nix b/pkgs/development/python-modules/dask-awkward/default.nix
index 0890d5d0b009..bcc274b7771c 100644
--- a/pkgs/development/python-modules/dask-awkward/default.nix
+++ b/pkgs/development/python-modules/dask-awkward/default.nix
@@ -13,16 +13,16 @@
 
 buildPythonPackage rec {
   pname = "dask-awkward";
-  version = "2023.10.0";
-  format = "pyproject";
+  version = "2023.10.1";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "dask-contrib";
-    repo = pname;
+    repo = "dask-awkward";
     rev = "refs/tags/${version}";
-    hash = "sha256-02TOUET8frAg8puUmZfB1fRV0s85+Gl/GVgFvGvtBYQ=";
+    hash = "sha256-ov5vE9O+dq0ByfSMluQl7NN0vZAcvvBX27iwoYSruSs=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
