From: "Franklin Delehelle" <franklin.delehelle@odena.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: update the network list as supported by lighthouse 4.6.0
Date: Mon, 03 Jun 2024 10:59:33 +0000
Message-ID: <316875.patch.3b69d86481a4@nixpkgs.nixlore.dev>
In-Reply-To: <316875@nixpkgs.nixlore.dev>
References: <316875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316875/commits/3b69d86481a4ae7afee53f25236dca7d17bc2f8f
X-GitHub-Login: delehef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/blockchain/ethereum/lighthouse.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/blockchain/ethereum/lighthouse.nix b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
index dcf56e187eae..c5b6b21a9d2b 100644
--- a/nixos/modules/services/blockchain/ethereum/lighthouse.nix
+++ b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
@@ -192,7 +192,7 @@ in {
       };
 
       network = mkOption {
-        type = types.enum [ "mainnet" "prater" "goerli" "gnosis" "kiln" "ropsten" "sepolia" ];
+        type = types.enum [ "mainnet" "prater" "goerli" "gnosis" "chiado" "sepolia" "holesky" ];
         default = "mainnet";
         description = ''
           The network to connect to. Mainnet is the default ethereum network.
