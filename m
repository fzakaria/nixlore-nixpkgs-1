From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/72] postgresqlPackages.pgx_ulid: sort arguments
Date: Sun, 16 Mar 2025 20:39:02 +0000
Message-ID: <390487.patch.53fc911cbd36@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/53fc911cbd36848f921c38108d803f0675525387
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgx_ulid.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix b/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix
index a063dd82ee46..3db15229739a 100644
--- a/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix
@@ -1,7 +1,7 @@
 {
-  lib,
   buildPgrxExtension,
   fetchFromGitHub,
+  lib,
   nix-update-script,
   postgresql,
   util-linux,
