From: "Gabe Venberg" <gabevenberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/restic-rest-server: fixed typos.
Date: Mon, 21 Apr 2025 08:23:47 +0000
Message-ID: <400489.patch.85d3d48fa6fb@nixpkgs.nixlore.dev>
In-Reply-To: <400489@nixpkgs.nixlore.dev>
References: <400489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400489/commits/85d3d48fa6fb4834bc7496c3b0d57f828d09763e
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic-rest-server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/restic-rest-server.nix b/nixos/modules/services/backup/restic-rest-server.nix
index f1b81d451a73..e8d34e879dc5 100644
--- a/nixos/modules/services/backup/restic-rest-server.nix
+++ b/nixos/modules/services/backup/restic-rest-server.nix
@@ -39,7 +39,7 @@ in
     htpasswd-file = lib.mkOption {
       default = null;
       type = lib.types.nullOr lib.types.path;
-      description = "The path to the servers .htpasswd file. Defaults to {dataDir}/htpasswd.";
+      description = "The path to the servers .htpasswd file. Defaults to `\${dataDir}/.htpasswd`.";
     };
 
     privateRepos = lib.mkOption {
