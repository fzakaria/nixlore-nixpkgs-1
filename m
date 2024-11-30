From: "pascal" <sarl@hubrecht.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] privatebin: fix description typo
Date: Sat, 30 Nov 2024 13:34:03 +0000
Message-ID: <360424.patch.e06fd9023948@nixpkgs.nixlore.dev>
In-Reply-To: <360424@nixpkgs.nixlore.dev>
References: <360424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360424/commits/e06fd9023948122439d7e39866c77bb5d29b5a22
X-GitHub-Login: hansemschnokeloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
