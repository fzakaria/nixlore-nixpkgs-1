From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/postgresql: wording PERMISSIONS -> PRIVILEGES
Date: Mon, 13 Nov 2023 15:37:19 +0000
Message-ID: <267238.patch.8aeb05ca18a6@nixpkgs.nixlore.dev>
In-Reply-To: <267238@nixpkgs.nixlore.dev>
References: <267238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267238/commits/8aeb05ca18a61d56d081266a742764ec49c53224
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ryan Lahfa <masterancpp@gmail.com>
---
 nixos/modules/services/databases/postgresql.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index d2d8237eef1e..d266930ee1e7 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -43,7 +43,7 @@ services.postgresql.dataDir = "/data/postgresql";
 
 As of NixOS 23.11, `services.postgresql.ensureUsers.*.ensurePermissions` has been deprecated, after a change to default permissions in PostgreSQL 15 invalidated most of its previous use cases:
 
-- In psql < 15, `ALL PERMISSIONS` used to include `CREATE TABLE`, where in psql >= 15 that would be a separate permission
+- In psql < 15, `ALL PRIVILEGES` used to include `CREATE TABLE`, where in psql >= 15 that would be a separate permission
 - psql >= 15 instead gives only the database owner create permissions
 - Even on psql < 15 (or databases migrated to >= 15), it is recommended to manually assign permissions along these lines
   - https://www.postgresql.org/docs/release/15.0/
