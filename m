From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] services.mysqlBackup: add myselfe as maintainer
Date: Thu, 12 Dec 2024 15:39:51 +0000
Message-ID: <364630.patch.8b4703426c0e@nixpkgs.nixlore.dev>
In-Reply-To: <364630@nixpkgs.nixlore.dev>
References: <364630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364630/commits/8b4703426c0e129ca8425fbf5e396158ccd4b8fe
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/mysql-backup.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/backup/mysql-backup.nix b/nixos/modules/services/backup/mysql-backup.nix
index c4264120f997..ef6e94ddd1d5 100644
--- a/nixos/modules/services/backup/mysql-backup.nix
+++ b/nixos/modules/services/backup/mysql-backup.nix
@@ -214,4 +214,6 @@ in
       ];
     };
   };
+
+  meta.maintainers = [ lib.maintainers._6543 ];
 }
