From: "eapo" <e@eaposztrof.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update aerospike.nix
Date: Thu, 16 Jan 2025 00:05:52 +0000
Message-ID: <374174.patch.0f62cbea252b@nixpkgs.nixlore.dev>
In-Reply-To: <374174@nixpkgs.nixlore.dev>
References: <374174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374174/commits/0f62cbea252b0872849c717fb228d19cf983605c
X-GitHub-Login: eapo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/aerospike.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/aerospike.nix b/nixos/modules/services/databases/aerospike.nix
index 3e9bb5381148..32b45e4b6e25 100644
--- a/nixos/modules/services/databases/aerospike.nix
+++ b/nixos/modules/services/databases/aerospike.nix
@@ -13,7 +13,7 @@ let
     service {
       user aerospike
       group aerospike
-      paxos-single-replica-limit 1 # Number of nodes where the replica count is automatically reduced to 1.
+#      paxos-single-replica-limit 1 # Number of nodes where the replica count is automatically reduced to 1.
       proto-fd-max 15000
       work-directory ${cfg.workDir}
     }
