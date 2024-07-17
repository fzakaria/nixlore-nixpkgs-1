From: "Nishimara" <admin@abdulakh.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] settings description: point to master
Date: Wed, 17 Jul 2024 12:33:59 +0000
Message-ID: <327903.patch.dee4f09a9d6d@nixpkgs.nixlore.dev>
In-Reply-To: <327903@nixpkgs.nixlore.dev>
References: <327903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327903/commits/dee4f09a9d6df608c4d488bafcb94f174c7bd5ab
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/zapret.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
index d3a9c56971cf..e69a6708a70b 100644
--- a/nixos/modules/services/networking/zapret.nix
+++ b/nixos/modules/services/networking/zapret.nix
@@ -22,7 +22,7 @@ in {
       description = "
         Rules for zapret to work. Run ```bash nix-shell -p zapret --command blockcheck``` to get values to pass here.
 
-        Config example can be found here https://github.com/bol-van/zapret/blob/${cfg.package.src.ref}/config
+        Config example can be found here https://github.com/bol-van/zapret/blob/master/config
       ";
     };
 
