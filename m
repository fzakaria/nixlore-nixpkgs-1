From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] ethercalc: remove reference to python2
Date: Fri, 21 Mar 2025 00:51:59 +0000
Message-ID: <391707.patch.a06ebb3b609e@nixpkgs.nixlore.dev>
In-Reply-To: <391707@nixpkgs.nixlore.dev>
References: <391707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391707/commits/a06ebb3b609ec2740849211b93d4551d7e4f0b91
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs.nodejs_20 uses python3, which means pkgs.python2 will never be used
---
 pkgs/servers/web-apps/ethercalc/node-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/web-apps/ethercalc/node-packages.nix b/pkgs/servers/web-apps/ethercalc/node-packages.nix
index 1042cdba2cb6..0d1f60098bb6 100644
--- a/pkgs/servers/web-apps/ethercalc/node-packages.nix
+++ b/pkgs/servers/web-apps/ethercalc/node-packages.nix
@@ -13,7 +13,6 @@ let
     inherit (pkgs)
       stdenv
       lib
-      python2
       runCommand
       writeTextFile
       writeShellScript
