From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-tqdm: 4.70.0.20261122 -> 4.70.0.20261204
Date: Sat, 12 Dec 2026 03:46:26 +0000
Message-ID: <601155.patch.d73f2eb2c322@nixpkgs.nixlore.dev>
In-Reply-To: <601155@nixpkgs.nixlore.dev>
References: <601155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601155/commits/d73f2eb2c322eb700a3a6b9fef808f66fc193b33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-tqdm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-tqdm/default.nix b/pkgs/development/python-modules/types-tqdm/default.nix
index b41df8e93444..8000866088cf 100644
--- a/pkgs/development/python-modules/types-tqdm/default.nix
+++ b/pkgs/development/python-modules/types-tqdm/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-tqdm";
-  version = "4.70.0.20261122";
+  version = "4.70.0.20261204";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_tqdm";
     inherit (finalAttrs) version;
-    hash = "sha256-8sSsXgQ+5U1zzRq8PxEdx6KrnucX61k7jnMwwybD5ho=";
+    hash = "sha256-R6NhGTxb+gTBlj40MtPQph/phvQZRfeaUJ2gzglrS44=";
   };
 
   build-system = [ setuptools ];
