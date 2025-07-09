From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangayomi: 0.6.25 -> 0.6.3
Date: Wed, 09 Jul 2025 18:22:55 +0000
Message-ID: <423856.patch.7a1ed81a399f@nixpkgs.nixlore.dev>
In-Reply-To: <423856@nixpkgs.nixlore.dev>
References: <423856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423856/commits/7a1ed81a399f832619de9f9c5bc33bc5d3afda3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangayomi/package.nix       |  4 +-
 pkgs/by-name/ma/mangayomi/pubspec.lock.json | 46 +++++++++++++++++++--
 2 files changed, 45 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/mangayomi/package.nix b/pkgs/by-name/ma/mangayomi/package.nix
index ff6d2b98f6f4..c78466058195 100644
--- a/pkgs/by-name/ma/mangayomi/package.nix
+++ b/pkgs/by-name/ma/mangayomi/package.nix
@@ -13,13 +13,13 @@
 
 let
   pname = "mangayomi";
-  version = "0.6.25";
+  version = "0.6.3";
 
   src = fetchFromGitHub {
     owner = "kodjodevf";
     repo = "mangayomi";
     tag = "v${version}";
-    hash = "sha256-vuikoTyvUESz9ZESo4gy76syLYVO1WZdvoJf6NsyW4Y=";
+    hash = "sha256-nlA5DLYSj9VVpDo7o5Umccoz8RAF+ac3LWV7108t2Ds=";
   };
 
   metaCommon = {
diff --git a/pkgs/by-name/ma/mangayomi/pubspec.lock.json b/pkgs/by-name/ma/mangayomi/pubspec.lock.json
index 71d7cc1b1498..60e325e5018b 100644
--- a/pkgs/by-name/ma/mangayomi/pubspec.lock.json
+++ b/pkgs/by-name/ma/mangayomi/pubspec.lock.json
@@ -440,11 +440,11 @@
       "dependency": "direct main",
       "description": {
         "name": "d4rt",
-        "sha256": "d38cde299f9e434b3c2bd0c07a7f3743e2853dfed60a3ed1f97685c34d922062",
+        "sha256": "40ecf0b73603a8268050e890eb4d037b5bdf4184f439cc18d593e83b100a19e7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.0.7"
+      "version": "0.0.9"
     },
     "dart_style": {
       "dependency": "transitive",
@@ -1054,6 +1054,36 @@
       "source": "hosted",
       "version": "2.1.0"
     },
+    "hive": {
+      "dependency": "direct main",
+      "description": {
+        "name": "hive",
+        "sha256": "8dcf6db979d7933da8217edcec84e9df1bdb4e4edc7fc77dbd5aa74356d6d941",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.2.3"
+    },
+    "hive_flutter": {
+      "dependency": "direct main",
+      "description": {
+        "name": "hive_flutter",
+        "sha256": "dca1da446b1d808a51689fb5d0c6c9510c0a2ba01e22805d492c73b68e33eecc",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.0"
+    },
+    "hive_generator": {
+      "dependency": "direct dev",
+      "description": {
+        "name": "hive_generator",
+        "sha256": "06cb8f58ace74de61f63500564931f9505368f45f98958bd7a6c35ba24159db4",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.1"
+    },
     "html": {
       "dependency": "direct main",
       "description": {
@@ -2141,6 +2171,16 @@
       "source": "hosted",
       "version": "1.5.0"
     },
+    "source_helper": {
+      "dependency": "transitive",
+      "description": {
+        "name": "source_helper",
+        "sha256": "86d247119aedce8e63f4751bd9626fc9613255935558447569ad42f9f5b48b3c",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.3.5"
+    },
     "source_span": {
       "dependency": "transitive",
       "description": {
@@ -2763,7 +2803,7 @@
     }
   },
   "sdks": {
-    "dart": ">=3.8.0 <4.0.0",
+    "dart": ">=3.8.1 <4.0.0",
     "flutter": ">=3.29.0"
   }
 }
