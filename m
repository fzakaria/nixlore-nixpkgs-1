From: =?utf-8?q?Yonghan_Ching_=E5=BA=84=E5=8B=87=E7=BF=B0?= <yonghan@y525.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] Update zerotierone.nix
Date: Sun, 17 Dec 2023 23:47:59 +0000
Message-ID: <275095.patch.43d5731011f4@nixpkgs.nixlore.dev>
In-Reply-To: <275095@nixpkgs.nixlore.dev>
References: <275095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275095/commits/43d5731011f4082acc773eed0913e05fdc2e00a6
X-GitHub-Login: yonghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/zerotierone.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
index eed8c707dc1e..79de68e8c45e 100644
--- a/nixos/modules/services/networking/zerotierone.nix
+++ b/nixos/modules/services/networking/zerotierone.nix
@@ -28,7 +28,7 @@ in
   };
 
   options.services.zerotierone.package = mkPackageOption pkgs "zerotierone" { };
-	
+
   options.services.zerotierone.localConf = mkOption {
     default = { };
     description = mdDoc ''
@@ -41,7 +41,7 @@ in
     };
     type = types.attrs;
   };
-  
+
   config = mkIf cfg.enable {
     systemd.services.zerotierone = {
       description = "ZeroTierOne";
