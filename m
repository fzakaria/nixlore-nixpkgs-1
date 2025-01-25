From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.materialx: 1.38.10 -> 1.39.2
Date: Sat, 25 Jan 2025 19:06:53 +0000
Message-ID: <376782.patch.a69fb0ad0108@nixpkgs.nixlore.dev>
In-Reply-To: <376782@nixpkgs.nixlore.dev>
References: <376782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376782/commits/a69fb0ad01086521d68c5f6c0dc8b9b5f39bb081
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/materialx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/materialx/default.nix b/pkgs/development/python-modules/materialx/default.nix
index b3ad7bbe0804..43e3c2dfa9a9 100644
--- a/pkgs/development/python-modules/materialx/default.nix
+++ b/pkgs/development/python-modules/materialx/default.nix
@@ -16,13 +16,13 @@
 
 buildPythonPackage rec {
   pname = "materialx";
-  version = "1.38.10";
+  version = "1.39.2";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "MaterialX";
-    rev = "v${version}";
-    hash = "sha256-/kMHmW2dptZNtjuhE5s+jvPRIdtY+FRiVtMU+tiBgQo=";
+    tag = "v${version}";
+    hash = "sha256-JWuk7impUGXUo9GnHzvyOahMZ1m/72jCFjfDdbyAifg=";
   };
 
   format = "other";
