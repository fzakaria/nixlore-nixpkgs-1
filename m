From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/postgresql: reword warning against initialScript
Date: Mon, 13 Nov 2023 15:37:18 +0000
Message-ID: <267238.patch.0d8fe9940774@nixpkgs.nixlore.dev>
In-Reply-To: <267238@nixpkgs.nixlore.dev>
References: <267238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267238/commits/0d8fe99407745bd0036cee80c597ca3fc3a1126b
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ryan Lahfa <masterancpp@gmail.com>
---
 nixos/modules/services/databases/postgresql.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index cc5f23a146aa..d2d8237eef1e 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -60,7 +60,7 @@ owner. Until `services.postgresql.ensureUsers.*.ensurePermissions` has
 been re-thought, if more users need access to the database, please use
 one of the following approaches:
 
-**WARNING:** please steer clear of `services.postgresql.initialScript`
+**WARNING:** `services.postgresql.initialScript` is not recommended for `ensurePermissions` replacement as …
 for this, as that is *only run on first start of PostgreSQL*.
 
 #### Assigning permissions in database `postStart` {#module-services-postgres-initializing-extra-permissions-post-start}
