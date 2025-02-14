From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/services.mysql: add myselfe as maintainer
Date: Fri, 14 Feb 2025 00:07:54 +0000
Message-ID: <381905.patch.6449da32b224@nixpkgs.nixlore.dev>
In-Reply-To: <381905@nixpkgs.nixlore.dev>
References: <381905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381905/commits/6449da32b224cad459b15e4c0850bd2aea1155e8
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                                  | 1 +
 nixos/modules/services/databases/mysql.nix | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 8b58e7e812ce..c64ef4208e30 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -253,6 +253,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /nixos/tests/postgresql @NixOS/postgres
 
 # MySQL/MariaDB and related stuff
+/nixos/modules/services/databases/mysql.nix     @6543
 /nixos/modules/services/backup/mysql-backup.nix @6543
 
 # Hardened profile & related modules
diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index efca1e933329..68ef50651f43 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -563,4 +563,6 @@ in
       ];
     };
   };
+
+  meta.maintainers = [ lib.maintainers._6543 ];
 }
