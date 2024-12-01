From: "pascal" <sarl@hubrecht.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] privatebin: fix description typo
Date: Sun, 01 Dec 2024 10:37:47 +0000
Message-ID: <360730.patch.4559447fa180@nixpkgs.nixlore.dev>
In-Reply-To: <360730@nixpkgs.nixlore.dev>
References: <360730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360730/commits/4559447fa1805f99edc0de2c628636aff5c94f6b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e06fd9023948122439d7e39866c77bb5d29b5a22)
---
 nixos/modules/services/web-apps/privatebin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/privatebin.nix b/nixos/modules/services/web-apps/privatebin.nix
index 6f6f9c27e389..4315664dabc2 100644
--- a/nixos/modules/services/web-apps/privatebin.nix
+++ b/nixos/modules/services/web-apps/privatebin.nix
@@ -74,8 +74,8 @@ in
       default = false;
       description = ''
         Whether to enable nginx or not. If enabled, an nginx virtual host will
-        be created for access to firefly-iii. If not enabled, then you may use
-        `''${config.services.firefly-iii.package}` as your document root in
+        be created for access to privatebin. If not enabled, then you may use
+        `''${config.services.privatebin.package}` as your document root in
         whichever webserver you wish to setup.
       '';
     };
