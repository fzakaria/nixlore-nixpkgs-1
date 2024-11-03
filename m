From: "Sam Rose" <samuel@supabase.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] postgresqlPackages.pg_net: rm maintainer self-addition for this PR
Date: Sun, 03 Nov 2024 23:20:52 +0000
Message-ID: <353532.patch.de015f4d6b38@nixpkgs.nixlore.dev>
In-Reply-To: <353532@nixpkgs.nixlore.dev>
References: <353532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353532/commits/de015f4d6b384c05f31f89abe3d17e9c9e83b0b9
X-GitHub-Login: samrose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_net.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_net.nix b/pkgs/servers/sql/postgresql/ext/pg_net.nix
index 9e169f545382..01492cc2a1d8 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_net.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_net.nix
@@ -36,10 +36,7 @@ stdenv.mkDerivation rec {
     description = "Async networking for Postgres";
     homepage = "https://github.com/supabase/pg_net";
     changelog = "https://github.com/supabase/pg_net/releases/tag/v${version}";
-    maintainers = with maintainers; [
-      thoughtpolice
-      samrose
-    ];
+    maintainers = with maintainers; [ thoughtpolice];
     platforms = postgresql.meta.platforms;
     license = licenses.postgresql;
   };
