From: "Ian Kerins" <git@isk.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postgresql: fix warning typo
Date: Sun, 17 Nov 2024 11:25:05 +0000
Message-ID: <356695.patch.25cd23219cc6@nixpkgs.nixlore.dev>
In-Reply-To: <356695@nixpkgs.nixlore.dev>
References: <356695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356695/commits/25cd23219cc6a44c480d0314290a7dff63cf99af
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 307090125f11e30c44a3572e53ac7c10613e8550)
---
 nixos/modules/services/databases/postgresql.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 22ff29fd95be..e3ab5d14d0f6 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -487,7 +487,7 @@ in
         mkThrow = ver: throw "postgresql_${ver} was removed, please upgrade your postgresql version.";
         mkWarn = ver: warn ''
           The postgresql package is not pinned and selected automatically by
-          `systemd.stateVersion`. Right now this is `pkgs.postgresql_${ver}`, the
+          `system.stateVersion`. Right now this is `pkgs.postgresql_${ver}`, the
           oldest postgresql version available and thus the next that will be
           removed when EOL on the next stable cycle.
 
