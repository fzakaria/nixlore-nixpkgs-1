From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] OWNERS: add postgres team to own cargo-pgrx
Date: Wed, 20 Nov 2024 21:27:30 +0000
Message-ID: <357670.patch.1596e0aa7dcf@nixpkgs.nixlore.dev>
In-Reply-To: <357670@nixpkgs.nixlore.dev>
References: <357670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357670/commits/1596e0aa7dcfefa869eba720d3137154c29d97ed
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is exclusively used to built PostgreSQL extensions.
---
 ci/OWNERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 9795b76eef46..8e0f5baeb993 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -241,6 +241,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 
 # PostgreSQL and related stuff
 /pkgs/servers/sql/postgresql @NixOS/postgres
+/pkgs/development/tools/rust/cargo-pgrx @NixOS/postgres
 /nixos/modules/services/databases/postgresql.md @NixOS/postgres
 /nixos/modules/services/databases/postgresql.nix @NixOS/postgres
 /nixos/tests/postgresql @NixOS/postgres
