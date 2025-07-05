From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpressPackages.plugins.sqlite-database-integration: init at 2.2.3
Date: Sat, 05 Jul 2025 04:07:03 +0000
Message-ID: <422599.patch.2851a5ad707c@nixpkgs.nixlore.dev>
In-Reply-To: <422599@nixpkgs.nixlore.dev>
References: <422599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422599/commits/2851a5ad707c7994ca9b297a86388f2d15e9f806
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/wordpress/packages/plugins.json       | 6 ++++++
 .../web-apps/wordpress/packages/wordpress-plugins.json      | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index 05c6e1fc3ca4..4177f3bc20d7 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -143,6 +143,12 @@
     "sha256": "1kqgmmaw99b164v554siygrxa3z7lxqhn0bwg7s01cm5fdg6i3dl",
     "version": "4.0.2"
   },
+  "sqlite-database-integration": {
+    "path": "sqlite-database-integration/tags/2.2.3",
+    "rev": "3322285",
+    "sha256": "1fggp3qpcdjk6a92wlv41kqmvnhs7dg1pb1ahan9n9wyja48acn8",
+    "version": "2.2.3"
+  },
   "static-mail-sender-configurator": {
     "path": "static-mail-sender-configurator/tags/0.10.0",
     "rev": "2941521",
diff --git a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
index ce32a1404fda..0c3b83416b25 100644
--- a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
@@ -23,6 +23,7 @@
 , "simple-login-captcha": "gpl2Plus"
 , "simple-mastodon-verification": "gpl2Plus"
 , "so-clean-up-wp-seo": "gpl3Plus"
+, "sqlite-database-integration": "gpl2Plus"
 , "static-mail-sender-configurator": "mit"
 , "surge": "gpl3Only"
 , "tc-custom-javascript": "gpl2Plus"
