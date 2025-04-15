From: "rowan amber-jones" <roarch@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] delete another silly
Date: Tue, 15 Apr 2025 13:49:42 +0000
Message-ID: <398871.patch.5f50ca903315@nixpkgs.nixlore.dev>
In-Reply-To: <398871@nixpkgs.nixlore.dev>
References: <398871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398871/commits/5f50ca903315fdf1e4975b560aa4fbf0ac129cba
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index fdf919f7901c..6f5c41623cf5 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -10,7 +10,7 @@ let
   inherit (utils.systemdUtils.unitOptions) unitOption;
 in
 {
-  options.config.services.restic.backups = lib.mkOption {
+  options.services.restic.backups = lib.mkOption {
     description = ''
       Periodic backups to create with Restic.
     '';
