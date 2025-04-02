From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] imput change
Date: Wed, 02 Apr 2025 03:39:46 +0000
Message-ID: <395368.patch.4d0bb0020eba@nixpkgs.nixlore.dev>
In-Reply-To: <395368@nixpkgs.nixlore.dev>
References: <395368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395368/commits/4d0bb0020eba966077a8724e6bf5755a260e4647
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mysql.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index ea4ffe07ef02..633875972038 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -388,6 +388,7 @@ in
         # Needed for the mysql_install_db command in the preStart script
         # which calls the hostname command.
         # SOME DIFF
+        pkgs.htop
         pkgs.nettools
       ];
 
