From: "Akshay Mankar" <itsakshaymankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloudPackages.apps: add uppush
Date: Wed, 02 Apr 2025 08:17:55 +0000
Message-ID: <395415.patch.e597a27087e8@nixpkgs.nixlore.dev>
In-Reply-To: <395415@nixpkgs.nixlore.dev>
References: <395415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395415/commits/e597a27087e8b5a23e78e39ba05f661a69d16978
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 468036c152b445fb0ec7cab9f01df3dc4f6993d1)
---
 pkgs/servers/nextcloud/packages/29.json             | 10 ++++++++++
 pkgs/servers/nextcloud/packages/30.json             | 10 ++++++++++
 pkgs/servers/nextcloud/packages/31.json             | 10 ++++++++++
 pkgs/servers/nextcloud/packages/nextcloud-apps.json |  1 +
 4 files changed, 31 insertions(+)

diff --git a/pkgs/servers/nextcloud/packages/29.json b/pkgs/servers/nextcloud/packages/29.json
index ae2ec06279da..8484efd96899 100644
--- a/pkgs/servers/nextcloud/packages/29.json
+++ b/pkgs/servers/nextcloud/packages/29.json
@@ -399,6 +399,16 @@
       "agpl"
     ]
   },
+  "uppush": {
+    "hash": "sha256-3QD3gtCfhs9tWrbiiPPV7lYxpzGQhc31unSZukcrvN0=",
+    "url": "https://codeberg.org/NextPush/uppush/archive/2.3.0.tar.gz",
+    "version": "2.3.0",
+    "description": "Once the mobile phone is connected with NextPush, push notifications can be forwarded to applications implementing UnifiedPush.\n\nMore information about UnifiedPush at https://unifiedpush.org",
+    "homepage": "",
+    "licenses": [
+      "agpl"
+    ]
+  },
   "user_oidc": {
     "hash": "sha256-qEsUJG63j+VRZc+tqeX4iTEs9/GIVsTsyeFEOwSBYCg=",
     "url": "https://github.com/nextcloud-releases/user_oidc/releases/download/v7.1.0/user_oidc-v7.1.0.tar.gz",
diff --git a/pkgs/servers/nextcloud/packages/30.json b/pkgs/servers/nextcloud/packages/30.json
index 9b6a6281e257..efe5f456d81a 100644
--- a/pkgs/servers/nextcloud/packages/30.json
+++ b/pkgs/servers/nextcloud/packages/30.json
@@ -389,6 +389,16 @@
       "agpl"
     ]
   },
+  "uppush": {
+    "hash": "sha256-3QD3gtCfhs9tWrbiiPPV7lYxpzGQhc31unSZukcrvN0=",
+    "url": "https://codeberg.org/NextPush/uppush/archive/2.3.0.tar.gz",
+    "version": "2.3.0",
+    "description": "Once the mobile phone is connected with NextPush, push notifications can be forwarded to applications implementing UnifiedPush.\n\nMore information about UnifiedPush at https://unifiedpush.org",
+    "homepage": "",
+    "licenses": [
+      "agpl"
+    ]
+  },
   "user_oidc": {
     "hash": "sha256-qEsUJG63j+VRZc+tqeX4iTEs9/GIVsTsyeFEOwSBYCg=",
     "url": "https://github.com/nextcloud-releases/user_oidc/releases/download/v7.1.0/user_oidc-v7.1.0.tar.gz",
diff --git a/pkgs/servers/nextcloud/packages/31.json b/pkgs/servers/nextcloud/packages/31.json
index 8f56ed916f30..00dceeef4df3 100644
--- a/pkgs/servers/nextcloud/packages/31.json
+++ b/pkgs/servers/nextcloud/packages/31.json
@@ -369,6 +369,16 @@
       "agpl"
     ]
   },
+  "uppush": {
+    "hash": "sha256-3QD3gtCfhs9tWrbiiPPV7lYxpzGQhc31unSZukcrvN0=",
+    "url": "https://codeberg.org/NextPush/uppush/archive/2.3.0.tar.gz",
+    "version": "2.3.0",
+    "description": "Once the mobile phone is connected with NextPush, push notifications can be forwarded to applications implementing UnifiedPush.\n\nMore information about UnifiedPush at https://unifiedpush.org",
+    "homepage": "",
+    "licenses": [
+      "agpl"
+    ]
+  },
   "user_oidc": {
     "hash": "sha256-qEsUJG63j+VRZc+tqeX4iTEs9/GIVsTsyeFEOwSBYCg=",
     "url": "https://github.com/nextcloud-releases/user_oidc/releases/download/v7.1.0/user_oidc-v7.1.0.tar.gz",
diff --git a/pkgs/servers/nextcloud/packages/nextcloud-apps.json b/pkgs/servers/nextcloud/packages/nextcloud-apps.json
index 0d25f9429a3a..11fa1e47941d 100644
--- a/pkgs/servers/nextcloud/packages/nextcloud-apps.json
+++ b/pkgs/servers/nextcloud/packages/nextcloud-apps.json
@@ -42,6 +42,7 @@
 , "twofactor_webauthn": "agpl3Plus"
 , "unroundedcorners": "agpl3Only"
 , "unsplash": "agpl3Only"
+, "uppush": "agpl3Plus"
 , "user_oidc": "agpl3Plus"
 , "user_saml": "agpl3Plus"
 , "whiteboard": "agpl3Plus"
