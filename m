From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] ci/OWNERS: add myselfe as maintainer for mysql-backup
Date: Thu, 12 Dec 2024 15:39:54 +0000
Message-ID: <364630.patch.233db85960bc@nixpkgs.nixlore.dev>
In-Reply-To: <364630@nixpkgs.nixlore.dev>
References: <364630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364630/commits/233db85960bc6037b25c11af84c278a5eb3812b4
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index bf6e070d80e4..53bc85394e46 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -251,6 +251,9 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /nixos/modules/services/databases/postgresql.nix @NixOS/postgres
 /nixos/tests/postgresql @NixOS/postgres
 
+# MySQL/MariaDB and related stuff
+/nixos/modules/services/backup/mysql-backup.nix @6543
+
 # Hardened profile & related modules
 /nixos/modules/profiles/hardened.nix                       @joachifm
 /nixos/modules/security/lock-kernel-modules.nix            @joachifm
