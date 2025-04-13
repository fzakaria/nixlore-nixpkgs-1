From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.duckdb: 25.4.8-unstable-2025-04-08 -> 25.4.8-unstable-2025-04-09
Date: Sun, 13 Apr 2025 12:50:21 +0000
Message-ID: <398349.patch.0eb521fb3359@nixpkgs.nixlore.dev>
In-Reply-To: <398349@nixpkgs.nixlore.dev>
References: <398349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398349/commits/0eb521fb3359a0ea40f4948a5fa8718142d72a7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/duckdb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/duckdb/default.nix b/pkgs/by-name/ya/yazi/plugins/duckdb/default.nix
index 92a797a83ba4..9e022261fbad 100644
--- a/pkgs/by-name/ya/yazi/plugins/duckdb/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/duckdb/default.nix
@@ -5,7 +5,7 @@
 }:
 mkYaziPlugin {
   pname = "duckdb.yazi";
-  version = "25.4.8-unstable-2025-04-08";
+  version = "25.4.8-unstable-2025-04-09";
 
   src = fetchFromGitHub {
     owner = "wylie102";
