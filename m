From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] touch file nixos/modules/services/databases/mysql.nix
Date: Wed, 02 Apr 2025 03:39:45 +0000
Message-ID: <395368.patch.b58af8eadd72@nixpkgs.nixlore.dev>
In-Reply-To: <395368@nixpkgs.nixlore.dev>
References: <395368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395368/commits/b58af8eadd72e6a5e407ad19ec52a46305b406a8
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mysql.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index a43482393641..ea4ffe07ef02 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -387,6 +387,7 @@ in
       path = [
         # Needed for the mysql_install_db command in the preStart script
         # which calls the hostname command.
+        # SOME DIFF
         pkgs.nettools
       ];
 
