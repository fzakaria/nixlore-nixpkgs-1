From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpressPackages.plugins.wp-fail2ban-addon-contact-form-7: init at 2.0.0
Date: Tue, 07 Jan 2025 20:57:43 +0000
Message-ID: <371916.patch.ba98f0dd990e@nixpkgs.nixlore.dev>
In-Reply-To: <371916@nixpkgs.nixlore.dev>
References: <371916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371916/commits/ba98f0dd990e98d177da3a1ffe6e670a061be7e7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1833c5e32eb170d4b53cc98d971ce50683e9df55)
---
 pkgs/servers/web-apps/wordpress/packages/plugins.json       | 6 ++++++
 .../web-apps/wordpress/packages/wordpress-plugins.json      | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index cd50e5f2c9a3..d626c7c6a18b 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -197,6 +197,12 @@
     "sha256": "1svp2a3xr6ajfhabz2n4rqcf9bzfr9dilc2n27ral9akc86lj1ii",
     "version": "5.3.2"
   },
+  "wp-fail2ban-addon-contact-form-7": {
+    "path": "wp-fail2ban-addon-contact-form-7/tags/2.0.0",
+    "rev": "3069647",
+    "sha256": "05qfh64dja3dbzs4z7y0gn9b0bm2a03babr3qkjn6g9v4wa6m36i",
+    "version": "2.0.0"
+  },
   "wp-fastest-cache": {
     "path": "wp-fastest-cache/tags/1.3.2",
     "rev": "3181365",
diff --git a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
index 8a83301bfdf9..ce32a1404fda 100644
--- a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
@@ -32,6 +32,7 @@
 , "worker": "gpl3Plus"
 , "wp-change-email-sender": "gpl2Plus"
 , "wp-fail2ban": "gpl3Plus"
+, "wp-fail2ban-addon-contact-form-7": "gpl3Plus"
 , "wp-fastest-cache": "gpl2Plus"
 , "wp-gdpr-compliance": "gpl2Plus"
 , "wp-import-export-lite": "gpl3Plus"
