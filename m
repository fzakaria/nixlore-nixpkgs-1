From: "Alexander Reynolds" <alex@theory.shop>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.nominal-api-protos: disable auto update
Date: Mon, 09 Jun 2025 02:26:16 +0000
Message-ID: <415169.patch.237660aa6457@nixpkgs.nixlore.dev>
In-Reply-To: <415169@nixpkgs.nixlore.dev>
References: <415169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415169/commits/237660aa6457d2851f5e499a801208b82edfd839
X-GitHub-Login: alkasm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nominal-api-protos/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/nominal-api-protos/default.nix b/pkgs/development/python-modules/nominal-api-protos/default.nix
index 59d978720958..2e080e4ff2c3 100644
--- a/pkgs/development/python-modules/nominal-api-protos/default.nix
+++ b/pkgs/development/python-modules/nominal-api-protos/default.nix
@@ -11,6 +11,7 @@ buildPythonPackage rec {
   version = "0.708.0";
   pyproject = true;
 
+  # nixpkgs-update: no auto update
   src = fetchPypi {
     inherit version;
     pname = "nominal_api_protos";
