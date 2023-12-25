From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgres: Fix markup for attribute name and path
Date: Mon, 25 Dec 2023 15:14:11 +0000
Message-ID: <276721.patch.c8444e23457d@nixpkgs.nixlore.dev>
In-Reply-To: <276721@nixpkgs.nixlore.dev>
References: <276721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276721/commits/c8444e23457d7cd4d464b1d21b1550d5b3d73015
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 nixos/modules/services/databases/postgresql.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index 7d141f12b5de..49af62076429 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -218,7 +218,7 @@ The upgrade process is:
   5. After the upgrade it's advisable to analyze the new cluster.
 
        - For PostgreSQL ≥ 14, use the `vacuumdb` command printed by the upgrades script.
-       - For PostgreSQL < 14, run (as `su -l postgres` in the [](#opt-services.postgresql.dataDir), in this example {file}`/var/lib/postgresql/13`):
+       - For PostgreSQL < 14, run (as `su -l postgres` in the `services.postgresql.dataDir`, in this example `/var/lib/postgresql/13`):
 
          ```
          $ ./analyze_new_cluster.sh
