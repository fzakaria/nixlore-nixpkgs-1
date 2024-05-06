From: "Ventus" <29584664+V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] ref: use `types.port` for cfg manager port definition
Date: Mon, 06 May 2024 14:37:28 +0000
Message-ID: <309573.patch.ab5e7986192e@nixpkgs.nixlore.dev>
In-Reply-To: <309573@nixpkgs.nixlore.dev>
References: <309573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309573/commits/ab5e7986192e1d1e878b01247cc74646baa5a1bd
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>
---
 nixos/modules/services/security/wazuh/wazuh.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/wazuh/wazuh.nix b/nixos/modules/services/security/wazuh/wazuh.nix
index cf14a65d9d50..ba85b6aa6e3f 100644
--- a/nixos/modules/services/security/wazuh/wazuh.nix
+++ b/nixos/modules/services/security/wazuh/wazuh.nix
@@ -24,7 +24,7 @@ in {
         };
 
         managerPort = mkOption {
-          type = types.int;
+          type = types.port;
           description = ''
             The port the manager is listening on to receive agent traffic.
           '';
