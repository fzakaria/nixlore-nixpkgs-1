From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dprint-plugin-toml: 0.6.3 -> 0.6.4
Date: Tue, 28 Jan 2025 11:23:29 +0000
Message-ID: <377533.patch.88d9c7ffb7b9@nixpkgs.nixlore.dev>
In-Reply-To: <377533@nixpkgs.nixlore.dev>
References: <377533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377533/commits/88d9c7ffb7b9b5cbd83c2f841b6d5048b34c87e4
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/dp/dprint/plugins/dprint-plugin-toml.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-toml.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-toml.nix
index 3eef32b0e3bd..c45e02804f64 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-toml.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-toml.nix
@@ -1,7 +1,7 @@
 { mkDprintPlugin }:
 mkDprintPlugin {
   description = "TOML code formatter.";
-  hash = "sha256-aDfo/sKfOeNpyfd/4N1LgL1bObTTnviYrA8T7M/1KNs=";
+  hash = "sha256-4g/nu8Wo7oF+8OAyXOzs9MuGpt2RFGvD58Bafnrr3ZQ=";
   initConfig = {
     configExcludes = [ ];
     configKey = "toml";
@@ -9,6 +9,6 @@ mkDprintPlugin {
   };
   pname = "dprint-plugin-toml";
   updateUrl = "https://plugins.dprint.dev/dprint/toml/latest.json";
-  url = "https://plugins.dprint.dev/toml-0.6.3.wasm";
-  version = "0.6.3";
+  url = "https://plugins.dprint.dev/toml-0.6.4.wasm";
+  version = "0.6.4";
 }
