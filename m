From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_net: 0.13.0 -> 0.14.0
Date: Sun, 15 Dec 2024 12:03:14 +0000
Message-ID: <365345.patch.e4d96ea9abed@nixpkgs.nixlore.dev>
In-Reply-To: <365345@nixpkgs.nixlore.dev>
References: <365345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365345/commits/e4d96ea9abed7b608f498d8b78d71c17cdb0cc5a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 338322d15ee57275eee1e2b0dfff0b941c0c08d0)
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
