From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] wordpressPackages.plugins.wp-fail2ban: init at 5.3.2
Date: Fri, 03 Jan 2025 13:48:44 +0000
Message-ID: <370606.patch.e98ac0fde62d@nixpkgs.nixlore.dev>
In-Reply-To: <370606@nixpkgs.nixlore.dev>
References: <370606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370606/commits/e98ac0fde62d21293731f7c3481c8681418c4538
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e619721c9bd245b1817b073eab5c8a3250983ac0)
---
 pkgs/servers/web-apps/wordpress/packages/plugins.json       | 6 ++++++
 .../web-apps/wordpress/packages/wordpress-plugins.json      | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index 0f376bcf2b90..cd50e5f2c9a3 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -191,6 +191,12 @@
     "sha256": "12r17xxwrnci5v18x71y44289z5dvvrj8xr3sfl1ipvlrvzggbfh",
     "version": "3.0"
   },
+  "wp-fail2ban": {
+    "path": "wp-fail2ban/tags/5.3.2",
+    "rev": "3131194",
+    "sha256": "1svp2a3xr6ajfhabz2n4rqcf9bzfr9dilc2n27ral9akc86lj1ii",
+    "version": "5.3.2"
+  },
   "wp-fastest-cache": {
     "path": "wp-fastest-cache/tags/1.3.2",
     "rev": "3181365",
diff --git a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
index f5db899e8bb2..8a83301bfdf9 100644
--- a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
@@ -31,6 +31,7 @@
 , "wordpress-seo": "gpl3Only"
 , "worker": "gpl3Plus"
 , "wp-change-email-sender": "gpl2Plus"
+, "wp-fail2ban": "gpl3Plus"
 , "wp-fastest-cache": "gpl2Plus"
 , "wp-gdpr-compliance": "gpl2Plus"
 , "wp-import-export-lite": "gpl3Plus"
