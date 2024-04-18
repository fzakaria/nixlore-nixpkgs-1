From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpressPackages.plugins.so-clean-up-wp-seo: init at 4.0.2
Date: Thu, 18 Apr 2024 19:39:34 +0000
Message-ID: <305129.patch.e73bbaf8d07f@nixpkgs.nixlore.dev>
In-Reply-To: <305129@nixpkgs.nixlore.dev>
References: <305129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305129/commits/e73bbaf8d07fafcb919d7a5a3c217d48d9ab2f68
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/wordpress/packages/plugins.json       | 6 ++++++
 .../web-apps/wordpress/packages/wordpress-plugins.json      | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index 4698aaee912c..fdc98742fdcb 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -137,6 +137,12 @@
     "sha256": "1r0jfcy7qmrcclnhfqja6rixs3w3ipadblpgk54s36b11gnkfs9q",
     "version": "1.1.3"
   },
+  "so-clean-up-wp-seo": {
+    "path": "so-clean-up-wp-seo/tags/4.0.2",
+    "rev": "3068954",
+    "sha256": "1ypvbpzaxgfgpk29b8snfvsmbb166irpb739rzyfs3b3857nnrvn",
+    "version": "4.0.2"
+  },
   "static-mail-sender-configurator": {
     "path": "static-mail-sender-configurator/tags/0.10.0",
     "rev": "2941521",
diff --git a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
index 3ffa1b4f0dd9..f5db899e8bb2 100644
--- a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
@@ -22,6 +22,7 @@
 , "opengraph": "asl20"
 , "simple-login-captcha": "gpl2Plus"
 , "simple-mastodon-verification": "gpl2Plus"
+, "so-clean-up-wp-seo": "gpl3Plus"
 , "static-mail-sender-configurator": "mit"
 , "surge": "gpl3Only"
 , "tc-custom-javascript": "gpl2Plus"
