From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] databricks-cli: 0.234 -> 0.235
Date: Wed, 04 Dec 2024 10:10:08 +0000
Message-ID: <361719.patch.cc947002e864@nixpkgs.nixlore.dev>
In-Reply-To: <361719@nixpkgs.nixlore.dev>
References: <361719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361719/commits/cc947002e8641df7328e47ddbc1079ee0d66b680
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add myself to maintainers
---
 pkgs/by-name/da/databricks-cli/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
index b96716525b70..20f1d4023a98 100644
--- a/pkgs/by-name/da/databricks-cli/package.nix
+++ b/pkgs/by-name/da/databricks-cli/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "databricks-cli";
-  version = "0.234.0";
+  version = "0.235.0";
 
   src = fetchFromGitHub {
     owner = "databricks";
     repo = "cli";
     rev = "v${version}";
-    hash = "sha256-I1S31a1JvXFXWw4EkS40efKEE9wsQlMdjVxEJDRTzA8=";
+    hash = "sha256-cjK2gjcUwrmU6R++BAwI1CYGCsunH3biqfcp1GQis8c=";
   };
 
   vendorHash = "sha256-Zih5NftJMbtLYG0Sej1BaErJ8NnU25mwhl3pfqSOSxc=";
@@ -58,6 +58,9 @@ buildGoModule rec {
     homepage = "https://github.com/databricks/cli";
     changelog = "https://github.com/databricks/cli/releases/tag/v${version}";
     license = licenses.databricks;
-    maintainers = with maintainers; [ kfollesdal ];
+    maintainers = with maintainers; [
+      kfollesdal
+      taranarmo
+    ];
   };
 }
