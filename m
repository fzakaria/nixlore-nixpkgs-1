From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.geodatasets: 2023.12.0 -> 2024.7.0
Date: Mon, 22 Jul 2024 00:55:49 +0000
Message-ID: <329028.patch.a07d787b1884@nixpkgs.nixlore.dev>
In-Reply-To: <329028@nixpkgs.nixlore.dev>
References: <329028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329028/commits/a07d787b1884b699f62235b9c20171fd9bab9a79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geodatasets/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/geodatasets/default.nix b/pkgs/development/python-modules/geodatasets/default.nix
index 306c152dffa9..e61305cd0371 100644
--- a/pkgs/development/python-modules/geodatasets/default.nix
+++ b/pkgs/development/python-modules/geodatasets/default.nix
@@ -13,15 +13,15 @@
 
 buildPythonPackage rec {
   pname = "geodatasets";
-  version = "2023.12.0";
+  version = "2024.7.0";
   pyproject = true;
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "geopandas";
     repo = "geodatasets";
-    rev = version;
-    hash = "sha256-yecAky3lCKcSgW4kkYTBNnyKyIWnGSBL600wVgGN8CE=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-DNM3DUtj+hfwiqjnCf3OSiSuuf1AbFnyCN9KPDBisyU=";
   };
 
   build-system = [ setuptools-scm ];
