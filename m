From: "Tanya" <tanyaarora1866@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datafusion: 40.1.0 -> 46.0.0
Date: Tue, 01 Apr 2025 04:08:00 +0000
Message-ID: <395068.patch.8d3b99c91ad7@nixpkgs.nixlore.dev>
In-Reply-To: <395068@nixpkgs.nixlore.dev>
References: <395068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395068/commits/8d3b99c91ad79555216dc2c49574c38b21904a36
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datafusion/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/datafusion/default.nix b/pkgs/development/python-modules/datafusion/default.nix
index 3584e4be235f..47063a503f0a 100644
--- a/pkgs/development/python-modules/datafusion/default.nix
+++ b/pkgs/development/python-modules/datafusion/default.nix
@@ -36,7 +36,7 @@ in
 
 buildPythonPackage rec {
   pname = "datafusion";
-  version = "40.1.0";
+  version = "46.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -44,13 +44,13 @@ buildPythonPackage rec {
     owner = "apache";
     repo = "arrow-datafusion-python";
     tag = version;
-    hash = "sha256-5WOSlx4XW9zO6oTY16lWQElShLv0ubflVPfSSEGrFgg=";
+    hash = "sha256-jzCHNxqoMf5Meh8sPnaifKvJ2Q+zk/c5l15JeulcMf8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     name = "datafusion-cargo-deps";
     inherit src;
-    hash = "sha256-xUpchV4UFEX1HkCpClOwxnEfGLVlOIX4UmzYKiUth9U=";
+    hash = "sha256-KgEMvwy7ZGcmuO3VFEj6qd3500lbEjKzT+kke3OnpSY=";
   };
 
   nativeBuildInputs = with rustPlatform; [
