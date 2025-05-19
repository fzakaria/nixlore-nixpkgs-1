From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.granian: 2.2.5 -> 2.3.0
Date: Mon, 19 May 2025 12:03:45 +0000
Message-ID: <408693.patch.a10c6a2007e2@nixpkgs.nixlore.dev>
In-Reply-To: <408693@nixpkgs.nixlore.dev>
References: <408693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408693/commits/a10c6a2007e2215a6c97db6efad110c12b055b7b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/granian/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
index 58e6159705d9..daa85be1b0f3 100644
--- a/pkgs/development/python-modules/granian/default.nix
+++ b/pkgs/development/python-modules/granian/default.nix
@@ -19,19 +19,19 @@
 
 buildPythonPackage rec {
   pname = "granian";
-  version = "2.2.5";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "emmett-framework";
     repo = "granian";
     tag = "v${version}";
-    hash = "sha256-fToH8sKh0M75D9YuyqkMEqY+cQio1NUmYdk/TEGy3fk=";
+    hash = "sha256-K/s2MrhkqC3bOFxGZ8+MKmdql6YdmfrV5hXQCK0njag=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-ThH4sk3yLvR9bklosUhCbklkcbpLW/5I1ukBNxUyqr8=";
+    hash = "sha256-oY/lsxd9JarP+nrcGG2bAqVHZTFJ3IwFY8WsXJvvORw=";
   };
 
   nativeBuildInputs = with rustPlatform; [
