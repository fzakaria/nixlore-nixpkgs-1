From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomlq: 0.1.6 -> 0.2.2
Date: Thu, 16 Jan 2025 03:36:13 +0000
Message-ID: <374213.patch.bf86c352563b@nixpkgs.nixlore.dev>
In-Reply-To: <374213@nixpkgs.nixlore.dev>
References: <374213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374213/commits/bf86c352563bdd25da39aad5ee729e42d1b82f81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomlq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tomlq/package.nix b/pkgs/by-name/to/tomlq/package.nix
index 171783c03936..c3133fca9062 100644
--- a/pkgs/by-name/to/tomlq/package.nix
+++ b/pkgs/by-name/to/tomlq/package.nix
@@ -5,17 +5,17 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "tomlq";
-  version = "0.1.6";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "cryptaliagy";
     repo = "tomlq";
     tag = version;
-    hash = "sha256-g8xjz8qCTiulTwcEbLTHYldw4PI+4ZfCOMJs+J6L1C4=";
+    hash = "sha256-obOR9q+fE5BnqZIsoL4zauKB+djEn1epqGwSjrI7QqU=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-/n1+8n0zGs9qS5QQcAfXJ1kmRkcfsCTxQonEaFsNdHo=";
+  cargoHash = "sha256-RkzAYVMycQwcewuP8wDbL06YddapyFhm+57CGOICey0=";
 
   meta = {
     description = "Tool for getting data from TOML files on the command line";
