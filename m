From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/26] fix typo
Date: Wed, 26 Feb 2025 01:37:55 +0000
Message-ID: <385143.patch.84d0d26b3b28@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143/commits/84d0d26b3b28f2fdef0aa67f98a996b479cb6e08
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 81559e9add79..e3614dcf6633 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -289,7 +289,7 @@ in
 
             containers.matrix-synapse = {
               autoStart = true;
-              nixpkgs = system.autoUpgrade.desync.for-synapse.pkgs;
+              nixpkgs = config.system.autoUpgrade.desync.for-synapse.path;
               config = {
                 services.matrix-synapse = {
                   # ...
