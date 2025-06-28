From: "Kabbone" <tobias@opel-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mautrix-whatsapp fixed missed service name
Date: Sat, 28 Jun 2025 07:43:17 +0000
Message-ID: <420710.patch.518eaabef39b@nixpkgs.nixlore.dev>
In-Reply-To: <420710@nixpkgs.nixlore.dev>
References: <420710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420710/commits/518eaabef39bcafcffd84bec79f65f7ba579ba6c
X-GitHub-Login: Kabbone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/mautrix-whatsapp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
index 50b66080f9bb..3dea3346f9f1 100644
--- a/nixos/modules/services/matrix/mautrix-whatsapp.nix
+++ b/nixos/modules/services/matrix/mautrix-whatsapp.nix
@@ -177,7 +177,7 @@ in
     };
 
     # Note: this is defined here to avoid the docs depending on `config`
-    services.kabbone_mautrix-whatsapp.settings.homeserver = optOneOf (
+    services.mautrix-whatsapp.settings.homeserver = optOneOf (
       with config.services;
       [
         (lib.mkIf matrix-synapse.enable (mkDefaults {
