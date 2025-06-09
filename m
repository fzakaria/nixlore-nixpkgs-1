From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nominal-api-protos: 0.708.0 -> 0.739.0
Date: Mon, 09 Jun 2025 02:25:39 +0000
Message-ID: <415168.patch.a3f18b97252a@nixpkgs.nixlore.dev>
In-Reply-To: <415168@nixpkgs.nixlore.dev>
References: <415168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415168/commits/a3f18b97252ac85435bdd72bc9faeed142960e04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/nominal-api-protos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nominal-api-protos/default.nix b/pkgs/development/python-modules/nominal-api-protos/default.nix
index 59d978720958..05c1e1be02ed 100644
--- a/pkgs/development/python-modules/nominal-api-protos/default.nix
+++ b/pkgs/development/python-modules/nominal-api-protos/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "nominal-api-protos";
-  version = "0.708.0";
+  version = "0.739.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "nominal_api_protos";
-    hash = "sha256-EYyBRmmCq4OA6xgf4JpajUtlJClkxxPn48Wmmy2mqN4=";
+    hash = "sha256-Ox28B5TJHHn2rUkndqyCPF+couLtb7pSDlCb4PpznwY=";
   };
 
   build-system = [ setuptools ];
