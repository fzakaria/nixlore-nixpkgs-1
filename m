From: "PapayaJackal" <145766029+PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/keycloak: fix broken links in assertions
Date: Mon, 16 Dec 2024 16:20:48 +0000
Message-ID: <365642.patch.51d3af589afd@nixpkgs.nixlore.dev>
In-Reply-To: <365642@nixpkgs.nixlore.dev>
References: <365642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365642/commits/51d3af589afdb9f0bc2af3467d7bdccbddb8071d
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/keycloak.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index 406b978d6704..fd99c832e439 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -512,7 +512,7 @@ in
           message = ''
             The option `services.keycloak.settings.hostname-url' has been removed.
             Set `services.keycloak.settings.hostname' instead.
-            See [New Hostname options](https://www.keycloak.org/docs/25.0.0/upgrading/#new-hostname-options) for details.
+            See [New Hostname options](https://www.keycloak.org/docs/latest/upgrading/#new-hostname-options) for details.
           '';
         }
         {
@@ -520,7 +520,7 @@ in
           message = ''
             The option `services.keycloak.settings.hostname-strict-backchannel' has been removed.
             Set `services.keycloak.settings.hostname-backchannel-dynamic' instead.
-            See [New Hostname options](https://www.keycloak.org/docs/25.0.0/upgrading/#new-hostname-options) for details.
+            See [New Hostname options](https://www.keycloak.org/docs/latest/upgrading/#new-hostname-options) for details.
           '';
         }
         {
