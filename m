From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_net: 0.13.0 -> 0.14.0
Date: Sat, 14 Dec 2024 22:05:48 +0000
Message-ID: <365253.patch.338322d15ee5@nixpkgs.nixlore.dev>
In-Reply-To: <365253@nixpkgs.nixlore.dev>
References: <365253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365253/commits/338322d15ee57275eee1e2b0dfff0b941c0c08d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_net.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_net.nix b/pkgs/servers/sql/postgresql/ext/pg_net.nix
index efe4c6c765bc..61ee9572467e 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_net.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_net.nix
@@ -9,7 +9,7 @@
 
 buildPostgresqlExtension rec {
   pname = "pg_net";
-  version = "0.13.0";
+  version = "0.14.0";
 
   buildInputs = [ curl ];
 
@@ -17,7 +17,7 @@ buildPostgresqlExtension rec {
     owner = "supabase";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-FRaTZPCJQPYAFmsJg22hYJJ0+gH1tMdDQoCQgiqEnaA=";
+    hash = "sha256-c1pxhTyrE5j6dY+M5eKAboQNofIORS+Dccz+7HKEKQI=";
   };
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error";
