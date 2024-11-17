From: "Ian Kerins" <git@isk.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postgresql: fix warning typo
Date: Sun, 17 Nov 2024 02:01:28 +0000
Message-ID: <356619.patch.307090125f11@nixpkgs.nixlore.dev>
In-Reply-To: <356619@nixpkgs.nixlore.dev>
References: <356619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356619/commits/307090125f11e30c44a3572e53ac7c10613e8550
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/postgresql.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index b4df05d2fe62..004e8130ad6e 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -492,7 +492,7 @@ in
         mkThrow = ver: throw "postgresql_${ver} was removed, please upgrade your postgresql version.";
         mkWarn = ver: warn ''
           The postgresql package is not pinned and selected automatically by
-          `systemd.stateVersion`. Right now this is `pkgs.postgresql_${ver}`, the
+          `system.stateVersion`. Right now this is `pkgs.postgresql_${ver}`, the
           oldest postgresql version available and thus the next that will be
           removed when EOL on the next stable cycle.
 
