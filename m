From: "JJ Brown" <jj.brown@oracle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Manually patching build for ethercalc since generating doesn't seem to work
Date: Wed, 30 Apr 2025 20:59:23 +0000
Message-ID: <403154.patch.c3e007e4ac40@nixpkgs.nixlore.dev>
In-Reply-To: <403154@nixpkgs.nixlore.dev>
References: <403154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403154/commits/c3e007e4ac40a523f92b298446be8d12cd456532
X-GitHub-Login: JJatOracle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/ethercalc/node-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/web-apps/ethercalc/node-packages.nix b/pkgs/servers/web-apps/ethercalc/node-packages.nix
index 0d1f60098bb6..1042cdba2cb6 100644
--- a/pkgs/servers/web-apps/ethercalc/node-packages.nix
+++ b/pkgs/servers/web-apps/ethercalc/node-packages.nix
@@ -13,6 +13,7 @@ let
     inherit (pkgs)
       stdenv
       lib
+      python2
       runCommand
       writeTextFile
       writeShellScript
