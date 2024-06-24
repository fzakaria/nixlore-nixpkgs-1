From: "Cody Schafer" <dev@codyps.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/lighthouse: update networks for 5.2.0
Date: Mon, 24 Jun 2024 05:23:12 +0000
Message-ID: <322106.patch.64e884c3a1a3@nixpkgs.nixlore.dev>
In-Reply-To: <322106@nixpkgs.nixlore.dev>
References: <322106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322106/commits/64e884c3a1a35d29aa82ea3e24382efe450cc16d
X-GitHub-Login: codyps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This list matches the networks supported by lighthouse 5.2.0
---
 nixos/modules/services/blockchain/ethereum/lighthouse.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/blockchain/ethereum/lighthouse.nix b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
index dcf56e187eae..a5ace1a9450f 100644
--- a/nixos/modules/services/blockchain/ethereum/lighthouse.nix
+++ b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
@@ -192,7 +192,7 @@ in {
       };
 
       network = mkOption {
-        type = types.enum [ "mainnet" "prater" "goerli" "gnosis" "kiln" "ropsten" "sepolia" ];
+        type = types.enum [ "mainnet" "gnosis" "chiado" "sepolia" "holesky" ];
         default = "mainnet";
         description = ''
           The network to connect to. Mainnet is the default ethereum network.
