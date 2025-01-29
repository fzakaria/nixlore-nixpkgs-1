From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.migen: 0.9.2-unstable-2024-12-25 -> 0.9.2-unstable-2025-01-16
Date: Wed, 29 Jan 2025 10:23:42 +0000
Message-ID: <377722.patch.48c529712ba9@nixpkgs.nixlore.dev>
In-Reply-To: <377722@nixpkgs.nixlore.dev>
References: <377722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377722/commits/48c529712ba979f644c21ef5054235bc18d6e047
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/migen/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/migen/default.nix b/pkgs/development/python-modules/migen/default.nix
index 830348a68d2a..8e02b3290a45 100644
--- a/pkgs/development/python-modules/migen/default.nix
+++ b/pkgs/development/python-modules/migen/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage {
   pname = "migen";
-  version = "0.9.2-unstable-2024-12-25";
+  version = "0.9.2-unstable-2025-01-16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "m-labs";
     repo = "migen";
-    rev = "4c2ae8dfeea37f235b52acb8166f12acaaae4f7c";
-    hash = "sha256-P4vaF+9iVekRAC2/mc9G7IwI6baBpPAxiDQ8uye4sAs=";
+    rev = "28e913e7114dae485747ccd8f9fd436ada2195f0";
+    hash = "sha256-5Rv7R8OO/CsjdDreo+vCUO7dIrTD+70meV5rIvHOGDk=";
   };
 
   nativeBuildInputs = [ setuptools ];
