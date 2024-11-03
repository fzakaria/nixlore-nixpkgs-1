From: "Sam Rose" <samuel@supabase.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] postgresqlPackages.pg_net: fmt
Date: Sun, 03 Nov 2024 23:20:53 +0000
Message-ID: <353532.patch.936ea0450d18@nixpkgs.nixlore.dev>
In-Reply-To: <353532@nixpkgs.nixlore.dev>
References: <353532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353532/commits/936ea0450d1859e64f77a05f2e7255e34823af5a
X-GitHub-Login: samrose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_net.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_net.nix b/pkgs/servers/sql/postgresql/ext/pg_net.nix
index 01492cc2a1d8..dcb547af6d3f 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_net.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_net.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     description = "Async networking for Postgres";
     homepage = "https://github.com/supabase/pg_net";
     changelog = "https://github.com/supabase/pg_net/releases/tag/v${version}";
-    maintainers = with maintainers; [ thoughtpolice];
+    maintainers = with maintainers; [ thoughtpolice ];
     platforms = postgresql.meta.platforms;
     license = licenses.postgresql;
   };
