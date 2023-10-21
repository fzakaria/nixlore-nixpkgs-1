From: "Kai Norman Clasen" <k.clasen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgbouncer: meta add `mainProgram`
Date: Sat, 21 Oct 2023 17:38:11 +0000
Message-ID: <262587.patch.9abfc70e652f@nixpkgs.nixlore.dev>
In-Reply-To: <262587@nixpkgs.nixlore.dev>
References: <262587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262587/commits/9abfc70e652fc0b5dc541d1e5b34b0f2c341f72d
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/pgbouncer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/sql/pgbouncer/default.nix b/pkgs/servers/sql/pgbouncer/default.nix
index 7f6cfa0f898a..dd47de907576 100644
--- a/pkgs/servers/sql/pgbouncer/default.nix
+++ b/pkgs/servers/sql/pgbouncer/default.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://www.pgbouncer.org/";
+    mainProgram = "pgbouncer";
     description = "Lightweight connection pooler for PostgreSQL";
     changelog = "https://github.com/pgbouncer/pgbouncer/releases/tag/pgbouncer_${replaceStrings ["."] ["_"] version}";
     license = licenses.isc;
