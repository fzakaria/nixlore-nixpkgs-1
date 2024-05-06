From: "Ventus" <29584664+V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] doc: redundant "required" in manager IP option docstring
Date: Mon, 06 May 2024 14:37:29 +0000
Message-ID: <309573.patch.d56225a6620e@nixpkgs.nixlore.dev>
In-Reply-To: <309573@nixpkgs.nixlore.dev>
References: <309573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309573/commits/d56225a6620e1057db9ff9be493c46e8d2f1a631
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>
---
 nixos/modules/services/security/wazuh/wazuh.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/wazuh/wazuh.nix b/nixos/modules/services/security/wazuh/wazuh.nix
index ba85b6aa6e3f..cc787056af7c 100644
--- a/nixos/modules/services/security/wazuh/wazuh.nix
+++ b/nixos/modules/services/security/wazuh/wazuh.nix
@@ -18,7 +18,7 @@ in {
         managerIP = mkOption {
           type = types.str;
           description = ''
-            The IP address or hostname of the manager. This is a required value.
+            The IP address or hostname of the manager.
           '';
           example = "192.168.1.2";
         };
