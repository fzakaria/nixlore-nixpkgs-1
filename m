From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/borgmatic: lib.mdDoc is deprecated
Date: Mon, 12 Aug 2024 15:08:11 +0000
Message-ID: <334161.patch.5c21c358358a@nixpkgs.nixlore.dev>
In-Reply-To: <334161@nixpkgs.nixlore.dev>
References: <334161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334161/commits/5c21c358358adc15230855476022bf0b54184485
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgmatic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
index 4a6e378472c2..4d744a735582 100644
--- a/nixos/modules/services/backup/borgmatic.nix
+++ b/nixos/modules/services/backup/borgmatic.nix
@@ -77,7 +77,7 @@ in
       type = types.attrsOf cfgType;
     };
 
-    enableConfigCheck = mkEnableOption (lib.mdDoc "checking all configurations during build time") // { default = true; };
+    enableConfigCheck = mkEnableOption "checking all configurations during build time" // { default = true; };
   };
 
   config =
