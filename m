From: "pascal" <sarl@hubrecht.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefly-iii: fix typo
Date: Sat, 30 Nov 2024 14:04:44 +0000
Message-ID: <360434.patch.002ebede7a73@nixpkgs.nixlore.dev>
In-Reply-To: <360434@nixpkgs.nixlore.dev>
References: <360434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360434/commits/002ebede7a73f03d9526feaccc3139e1c5dc6603
X-GitHub-Login: hansemschnokeloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/firefly-iii.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
index 338f04909320..0a2c81ce0d9b 100644
--- a/nixos/modules/services/web-apps/firefly-iii.nix
+++ b/nixos/modules/services/web-apps/firefly-iii.nix
@@ -182,7 +182,7 @@ in {
           DB_PORT = 3306;
           DB_DATABASE = "firefly";
           DB_USERNAME = "firefly";
-          DB_PASSWORD_FILE = "/var/secrets/firefly-iii-mysql-password.txt;
+          DB_PASSWORD_FILE = "/var/secrets/firefly-iii-mysql-password.txt";
         }
       '';
       type = submodule {
