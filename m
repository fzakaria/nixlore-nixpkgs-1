From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] postgresqlPackages.anonymizer: update description
Date: Fri, 01 Mar 2024 11:01:19 +0000
Message-ID: <292533.patch.b4f8ebd2955e@nixpkgs.nixlore.dev>
In-Reply-To: <292533@nixpkgs.nixlore.dev>
References: <292533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292533/commits/b4f8ebd2955e2c3ca9f37110b05646f9bd2670ac
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mario Rodas <marsam@users.noreply.github.com>
---
 pkgs/servers/sql/postgresql/ext/anonymizer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/anonymizer.nix b/pkgs/servers/sql/postgresql/ext/anonymizer.nix
index f7e65b06a9fa..430911d40108 100644
--- a/pkgs/servers/sql/postgresql/ext/anonymizer.nix
+++ b/pkgs/servers/sql/postgresql/ext/anonymizer.nix
@@ -27,6 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = pg-dump-anon.meta // {
-    description = "postgresql_anonymizer is an extension to mask or replace personally identifiable information (PII) or commercially sensitive data from a PostgreSQL database.";
+    description = "Extension to mask or replace personally identifiable information (PII) or commercially sensitive data from a PostgreSQL database";
   };
 })
