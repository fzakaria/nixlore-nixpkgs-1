From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] nixos/searx: move faviconcache to /var/cache
Date: Sun, 06 Oct 2024 02:01:24 +0000
Message-ID: <346777.patch.3e32a1a27cea@nixpkgs.nixlore.dev>
In-Reply-To: <346777@nixpkgs.nixlore.dev>
References: <346777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346777/commits/3e32a1a27cea6123892428f1739eee0aa1c3eefe
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/searx.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index 2a4c224f8e11..92a43dd6f46b 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -141,7 +141,7 @@ in
             favicons = {
               cfg_schema = 1;
               cache = {
-                db_url = "/run/searx/faviconcache.db";
+                db_url = "/var/cache/searx/faviconcache.db";
                 HOLD_TIME = 5184000;
                 LIMIT_TOTAL_BYTES = 2147483648;
                 BLOB_MAX_BYTES = 40960;
