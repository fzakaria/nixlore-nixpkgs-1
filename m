From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/postgresql/docs: service type -> serviceConfig.Type
Date: Mon, 13 Nov 2023 15:37:22 +0000
Message-ID: <267238.patch.84355b18b18c@nixpkgs.nixlore.dev>
In-Reply-To: <267238@nixpkgs.nixlore.dev>
References: <267238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267238/commits/84355b18b18ceabedeac649919838ae739614ff9
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/postgresql.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index acfe502cf33e..e5e0b7efec29 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -106,7 +106,7 @@ are already created.
 
 ```nix
     systemd.services."migrate-service1-db1" = {
-      type = "oneshot";
+      serviceConfig.Type = "oneshot";
       requiredBy = "service1.service";
       before = "service1.service";
       after = "postgresql.service";
@@ -143,7 +143,7 @@ are already created.
 
 ```nix
     systemd.services."migrate-service1-db1" = {
-      type = "oneshot";
+      serviceConfig.Type = "oneshot";
       requiredBy = "service1.service";
       before = "service1.service";
       after = "postgresql.service";
