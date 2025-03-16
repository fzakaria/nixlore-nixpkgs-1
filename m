From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/72] postgresqlPackages.pgddl: sort arguments
Date: Sun, 16 Mar 2025 20:39:01 +0000
Message-ID: <390487.patch.e0aaaa79ea91@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/e0aaaa79ea9180e008704d65e30b7b3f3b4fbfc8
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgddl.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgddl.nix b/pkgs/servers/sql/postgresql/ext/pgddl.nix
index b29e78c02725..fef7a6ef27d7 100644
--- a/pkgs/servers/sql/postgresql/ext/pgddl.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgddl.nix
@@ -1,10 +1,10 @@
 {
-  lib,
+  buildPostgresqlExtension,
   fetchFromGitHub,
+  lib,
+  perl,
   postgresql,
-  buildPostgresqlExtension,
   postgresqlTestExtension,
-  perl,
 }:
 buildPostgresqlExtension (finalAttrs: {
   pname = "pgddl";
