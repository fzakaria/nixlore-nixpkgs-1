From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.duckdb: 25.4.8-unstable-2025-04-20 -> 25.4.8-unstable-2025-04-28
Date: Fri, 02 May 2025 04:10:49 +0000
Message-ID: <403531.patch.dbc2444ad9fd@nixpkgs.nixlore.dev>
In-Reply-To: <403531@nixpkgs.nixlore.dev>
References: <403531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403531/commits/dbc2444ad9fd22f7810cbc7802d5c8f08c58f750
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/duckdb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/duckdb/default.nix b/pkgs/by-name/ya/yazi/plugins/duckdb/default.nix
index 91c8f9e5f99d..a6bf89025d60 100644
--- a/pkgs/by-name/ya/yazi/plugins/duckdb/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/duckdb/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "duckdb.yazi";
-  version = "25.4.8-unstable-2025-04-20";
+  version = "25.4.8-unstable-2025-04-28";
 
   src = fetchFromGitHub {
     owner = "wylie102";
     repo = "duckdb.yazi";
-    rev = "6259e2d26236854b966ebc71d28de0397ddbe4d8";
-    hash = "sha256-9DMqE/pihp4xT6Mo2xr51JJjudMRAesxD5JqQ4WXiM4=";
+    rev = "02f902dfaf22f20c121da49bfcf5500f4fb11d7d";
+    hash = "sha256-fESxJDU7befG2aDxm79M9Eq71RH1UwA4hi0OgK9vPbM=";
   };
 
   meta = {
