From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/karakeep: linkify link
Date: Thu, 19 Jun 2025 12:34:32 +0000
Message-ID: <418146.patch.828e7a12a032@nixpkgs.nixlore.dev>
In-Reply-To: <418146@nixpkgs.nixlore.dev>
References: <418146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418146/commits/828e7a12a0324ba2ee9dff61c775e403714f16d6
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/karakeep.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/karakeep.nix b/nixos/modules/services/web-apps/karakeep.nix
index 2f288f02a534..795df4db22db 100644
--- a/nixos/modules/services/web-apps/karakeep.nix
+++ b/nixos/modules/services/web-apps/karakeep.nix
@@ -102,7 +102,7 @@ in
             {option}`services.meilisearch.settings.experimental_dumpless_upgrade`
             overrides this option if set explicitly.
 
-            More information at https://www.meilisearch.com/docs/learn/update_and_migration/updating#dumpless-upgrade
+            More information at <https://www.meilisearch.com/docs/learn/update_and_migration/updating#dumpless-upgrade>.
           '';
           type = lib.types.bool;
         };
