From: "0x5a4" <bej86nug@hhu.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nextcloudPackages.apps: add files_retention
Date: Fri, 07 Feb 2025 16:49:09 +0000
Message-ID: <380137.patch.28e38e6c4012@nixpkgs.nixlore.dev>
In-Reply-To: <380137@nixpkgs.nixlore.dev>
References: <380137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380137/commits/28e38e6c4012049b8db253fe5959dbd9e1bb296c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7ba831bcd119c38e26e48646b157d63c640b0daa)
---
 pkgs/servers/nextcloud/packages/29.json             | 10 ++++++++++
 pkgs/servers/nextcloud/packages/30.json             | 10 ++++++++++
 pkgs/servers/nextcloud/packages/nextcloud-apps.json |  1 +
 3 files changed, 21 insertions(+)

diff --git a/pkgs/servers/nextcloud/packages/29.json b/pkgs/servers/nextcloud/packages/29.json
index 552510380993..ec5de29de1f1 100644
--- a/pkgs/servers/nextcloud/packages/29.json
+++ b/pkgs/servers/nextcloud/packages/29.json
@@ -109,6 +109,16 @@
       "agpl"
     ]
   },
+  "files_retention": {
+    "hash": "sha256-VLgbz9zdEqXYEEvYfzHqWbnbDPyxtSzV8XYRb7M1axM=",
+    "url": "https://github.com/nextcloud-releases/files_retention/releases/download/v1.18.0/files_retention-v1.18.0.tar.gz",
+    "version": "1.18.0",
+    "description": "An app for Nextcloud to control automatic deletion of files after a given time.\nOptionally the users can be informed the day before.",
+    "homepage": "https://github.com/nextcloud/files_retention",
+    "licenses": [
+      "agpl"
+    ]
+  },
   "forms": {
     "hash": "sha256-Fso4vxcn+4lCuWpgPMmp4dUMMeDaZrXne3CCnt4p7Rg=",
     "url": "https://github.com/nextcloud-releases/forms/releases/download/v4.3.6/forms-v4.3.6.tar.gz",
diff --git a/pkgs/servers/nextcloud/packages/30.json b/pkgs/servers/nextcloud/packages/30.json
index 885cc310ee45..bf7b81a07c00 100644
--- a/pkgs/servers/nextcloud/packages/30.json
+++ b/pkgs/servers/nextcloud/packages/30.json
@@ -109,6 +109,16 @@
       "agpl"
     ]
   },
+  "files_retention": {
+    "hash": "sha256-krJOb925AjmnwmkFYg00eC4KmICr4Tf3jUANYWTRJdA=",
+    "url": "https://github.com/nextcloud-releases/files_retention/releases/download/v1.19.0/files_retention-v1.19.0.tar.gz",
+    "version": "1.19.0",
+    "description": "An app for Nextcloud to control automatic deletion of files after a given time.\nOptionally the users can be informed the day before.",
+    "homepage": "https://github.com/nextcloud/files_retention",
+    "licenses": [
+      "agpl"
+    ]
+  },
   "forms": {
     "hash": "sha256-Fso4vxcn+4lCuWpgPMmp4dUMMeDaZrXne3CCnt4p7Rg=",
     "url": "https://github.com/nextcloud-releases/forms/releases/download/v4.3.6/forms-v4.3.6.tar.gz",
diff --git a/pkgs/servers/nextcloud/packages/nextcloud-apps.json b/pkgs/servers/nextcloud/packages/nextcloud-apps.json
index 0e3521ec5ffd..3cec04a790d3 100644
--- a/pkgs/servers/nextcloud/packages/nextcloud-apps.json
+++ b/pkgs/servers/nextcloud/packages/nextcloud-apps.json
@@ -11,6 +11,7 @@
 , "files_automatedtagging" : "agpl3Plus"
 , "files_markdown": "agpl3Plus"
 , "files_mindmap": "agpl3Plus"
+, "files_retention": "agpl3Plus"
 , "files_texteditor": "agpl3Plus"
 , "forms": "agpl3Plus"
 , "gpoddersync": "agpl3Only"
