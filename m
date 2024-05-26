From: "Scott Dier" <scott@dier.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timescaledb_toolkit: Fix license metadata to TSL license.
Date: Sun, 26 May 2024 22:51:41 +0000
Message-ID: <314963.patch.d5c9f4b273aa@nixpkgs.nixlore.dev>
In-Reply-To: <314963@nixpkgs.nixlore.dev>
References: <314963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314963/commits/d5c9f4b273aae04aa38a53a4794dc107ee4fed97
X-GitHub-Login: sdier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix b/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
index 96bff3fe20b3..eb2f5750059e 100644
--- a/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
+++ b/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
@@ -40,7 +40,7 @@
     homepage = "https://github.com/timescale/timescaledb-toolkit";
     maintainers = with maintainers; [ typetetris ];
     platforms = postgresql.meta.platforms;
-    license = licenses.asl20;
+    license = licenses.tsl;
 
     # as it needs to be used with timescaledb, simply use the condition from there
     broken = stdenv.isDarwin;
