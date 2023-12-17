From: =?utf-8?q?Yonghan_Ching_=E5=BA=84=E5=8B=87=E7=BF=B0?= <yonghan@y525.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] delete trailing whitespace at row 70
Date: Sun, 17 Dec 2023 23:48:04 +0000
Message-ID: <275095.patch.1124e799ec38@nixpkgs.nixlore.dev>
In-Reply-To: <275095@nixpkgs.nixlore.dev>
References: <275095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275095/commits/1124e799ec385c2f30b501418fc2294dbc866ae2
X-GitHub-Login: yonghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/zerotierone.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
index ad858bc3cf27..0e6051777c69 100644
--- a/nixos/modules/services/networking/zerotierone.nix
+++ b/nixos/modules/services/networking/zerotierone.nix
@@ -67,7 +67,7 @@ in
         elif [ -f "${localConfFilePath}" ]
           mv ${localConfFilePath} ${localConfFilePath}.bak
         fi
-      '' + optionalString (cfg.localConf != null) '' 
+      '' + optionalString (cfg.localConf != null) ''
         ln -s ${localConfFile} ${localConfFilePath}
       '';
 
