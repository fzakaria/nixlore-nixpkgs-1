From: "Andreas Zweili" <andreas@zweili.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/librenms: update links to config_definitions.json
Date: Sat, 24 May 2025 14:06:46 +0000
Message-ID: <410533.patch.2006b1345cad@nixpkgs.nixlore.dev>
In-Reply-To: <410533@nixpkgs.nixlore.dev>
References: <410533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410533/commits/2006b1345cad44e62b7af474052208547b5441b7
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/librenms.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index e9d1f329f9fe..13a233f5b607 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -377,7 +377,7 @@ in
         Attrset of the LibreNMS configuration.
         See <https://docs.librenms.org/Support/Configuration/> for reference.
 
-        All possible options and their defaults are listed [here](https://github.com/librenms/librenms/blob/master/misc/config_definitions.json).
+        All possible options and their defaults are listed [here](https://github.com/librenms/librenms/blob/master/resources/definitions/config_definitions.json).
         Be aware, that in case you want to extend a setting that is of type list, you will overwrite the defaults and not extend them.
         Therefore you have to include the defaults as well, if you want to use them.
 
@@ -396,7 +396,7 @@ in
       default = null;
       description = ''
         Additional config for LibreNMS that will be appended to the `config.php`. See
-        <https://github.com/librenms/librenms/blob/master/misc/config_definitions.json>
+        <https://github.com/librenms/librenms/blob/master/resources/definitions/config_definitions.json>
         for possible options. Useful if you want to use PHP-Functions in your config.
       '';
     };
