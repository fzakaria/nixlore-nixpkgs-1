From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.primp: 0.6.4 -> 0.6.5
Date: Tue, 12 Nov 2024 10:47:58 +0000
Message-ID: <355393.patch.40c8c30db79c@nixpkgs.nixlore.dev>
In-Reply-To: <355393@nixpkgs.nixlore.dev>
References: <355393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355393/commits/40c8c30db79cb8a20a5009d0f7e81b6ea98ee5e8
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/primp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/primp/default.nix b/pkgs/development/python-modules/primp/default.nix
index 97db576116cd..f9fcb26d64d9 100644
--- a/pkgs/development/python-modules/primp/default.nix
+++ b/pkgs/development/python-modules/primp/default.nix
@@ -25,20 +25,20 @@ let
 in
 buildPythonPackage rec {
   pname = "primp";
-  version = "0.6.4";
+  version = "0.6.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "deedy5";
     repo = "primp";
     rev = "refs/tags/v${version}";
-    hash = "sha256-wCD99eEU4RW8kUJY72cXhJh5124PVd6kJt+HZjm/hFI=";
+    hash = "sha256-dexJdeNGpRsPLk8b/gNeQc1dsQLOiXNL5zgDEN9qHfQ=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     name = "${pname}-${version}";
-    hash = "sha256-iY6TSc7GU6OWVUpW6qpwH4g9/eGKhP/YZ5PQoO8NmVc=";
+    hash = "sha256-0mkrs50l0JEUH1WsM/Bp8AblCy6nkuohZKDsp6OVQpM=";
   };
 
   nativeBuildInputs = [
