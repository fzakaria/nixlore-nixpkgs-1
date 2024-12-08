From: "nikolaizombie1" <fabio.matos999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gamut-cli: init at v0.9.0
Date: Sun, 08 Dec 2024 16:45:14 +0000
Message-ID: <363281.patch.b5e1e3b6ecc2@nixpkgs.nixlore.dev>
In-Reply-To: <363281@nixpkgs.nixlore.dev>
References: <363281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363281/commits/b5e1e3b6ecc2065c805fd9c6a42783b69437a5b9
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamut-cli/package.nix | 48 +++++++++++++--------------
 1 file changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/ga/gamut-cli/package.nix b/pkgs/by-name/ga/gamut-cli/package.nix
index 91a3d9b8718e..c20bcb792bf4 100644
--- a/pkgs/by-name/ga/gamut-cli/package.nix
+++ b/pkgs/by-name/ga/gamut-cli/package.nix
@@ -3,30 +3,30 @@
   fetchFromGitHub,
   lib,
 }:
-  buildGoModule rec {
-    pname = "gamut-cli";
-    version = "0.9.0";
+buildGoModule rec {
+  pname = "gamut-cli";
+  version = "0.9.0";
 
-    src = fetchFromGitHub {
-      owner = "nikolaizombie1";
-      repo = "gamut-cli";
-      rev = "v${version}";
-      hash = "sha256-ayBpx9GRE0pkVl8Zo9clsEoW+3Gwd7ynl5Ov1XO8q1I=";
-    };
+  src = fetchFromGitHub {
+    owner = "nikolaizombie1";
+    repo = "gamut-cli";
+    rev = "v${version}";
+    hash = "sha256-ayBpx9GRE0pkVl8Zo9clsEoW+3Gwd7ynl5Ov1XO8q1I=";
+  };
 
-    vendorHash = "sha256-2KtQpzgz6xTupbejkm95OVxnamZmBwanPmzUkjzkB+o=";
+  vendorHash = "sha256-2KtQpzgz6xTupbejkm95OVxnamZmBwanPmzUkjzkB+o=";
 
-    meta = with lib; {
-      description = "A command line interface for the gamut library made by muesli.";
-      homepage = "https://github.com/nikolaizombie1/gamut-cli/tree/main";
-      license = lib.licenses.gpl3;
-      maintainers = [
-        {
-          name = "Fabio J. Matos Nieves";
-          email = "fabio.matos999@gmail.com";
-          githubId = "70602908";
-          github = "nikolaizombie1";
-        }
-      ];
-    };
-  }
+  meta = with lib; {
+    description = "A command line interface for the gamut library made by muesli.";
+    homepage = "https://github.com/nikolaizombie1/gamut-cli/tree/main";
+    license = lib.licenses.gpl3;
+    maintainers = [
+      {
+        name = "Fabio J. Matos Nieves";
+        email = "fabio.matos999@gmail.com";
+        githubId = "70602908";
+        github = "nikolaizombie1";
+      }
+    ];
+  };
+}
