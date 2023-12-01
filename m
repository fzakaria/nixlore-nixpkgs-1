From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/postgresqlBackup: add Scrumplex as maintainer
Date: Fri, 01 Dec 2023 18:09:21 +0000
Message-ID: <271497.patch.9cba07e084c7@nixpkgs.nixlore.dev>
In-Reply-To: <271497@nixpkgs.nixlore.dev>
References: <271497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271497/commits/9cba07e084c77947f71a0a534880eb1ae6e987ed
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 58f091d5ac33943664b7567d68a6777ddc775df1)
---
 nixos/modules/services/backup/postgresql-backup.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/backup/postgresql-backup.nix b/nixos/modules/services/backup/postgresql-backup.nix
index 8941386bdefb..82067d8ade34 100644
--- a/nixos/modules/services/backup/postgresql-backup.nix
+++ b/nixos/modules/services/backup/postgresql-backup.nix
@@ -178,4 +178,5 @@ in {
     })
   ];
 
+  meta.maintainers = with lib.maintainers; [ Scrumplex ];
 }
