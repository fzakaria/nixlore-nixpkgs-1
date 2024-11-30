From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starpls: 0.1.15 -> 0.1.17
Date: Sat, 30 Nov 2024 08:49:27 +0000
Message-ID: <360344.patch.056774e6762b@nixpkgs.nixlore.dev>
In-Reply-To: <360344@nixpkgs.nixlore.dev>
References: <360344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360344/commits/056774e6762bc581443295a8e0b158b87c771053
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starpls/manifest.json | 18 +++++++++++-------
 pkgs/by-name/st/starpls/update.py     |  1 +
 2 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/st/starpls/manifest.json b/pkgs/by-name/st/starpls/manifest.json
index 99de0529906f..2d11d58eea61 100644
--- a/pkgs/by-name/st/starpls/manifest.json
+++ b/pkgs/by-name/st/starpls/manifest.json
@@ -1,17 +1,21 @@
 {
-  "version": "0.1.15",
+  "version": "0.1.17",
   "assets": {
     "x86_64-linux": {
-      "url": "https://github.com/withered-magic/starpls/releases/download/v0.1.15/starpls-linux-amd64",
-      "hash": "sha256-6rLYCRg7K36xKxW0nI86w6u1MjAPGTtJQbY5HCSukTE="
+      "url": "https://github.com/withered-magic/starpls/releases/download/v0.1.17/starpls-linux-amd64",
+      "hash": "sha256-LGW7KBC0/q/JMdpQSaTjqSqjjNqH49WoZJQMXKOkq5c="
     },
     "aarch64-linux": {
-      "url": "https://github.com/withered-magic/starpls/releases/download/v0.1.15/starpls-linux-aarch64",
-      "hash": "sha256-sHyPcaBlhZrepfnVGE5CxvZZOrBMT0qDP9hHj78CXJQ="
+      "url": "https://github.com/withered-magic/starpls/releases/download/v0.1.17/starpls-linux-aarch64",
+      "hash": "sha256-qsS0J4qiaj7nuC9Gv2hZHAuZ3L+GZFaZAazkxOlZvAc="
+    },
+    "x86_64-darwin": {
+      "url": "https://github.com/withered-magic/starpls/releases/download/v0.1.17/starpls-darwin-amd64",
+      "hash": "sha256-VB2Y8UMyVxkPmeA0wTlIq/0Rc4Yei9PZrMz86m111GA="
     },
     "aarch64-darwin": {
-      "url": "https://github.com/withered-magic/starpls/releases/download/v0.1.15/starpls-darwin-arm64",
-      "hash": "sha256-Q8U+Vagwb9F63N5UA8sAOd+tfCvyZMdtAmZcNgtwiSo="
+      "url": "https://github.com/withered-magic/starpls/releases/download/v0.1.17/starpls-darwin-arm64",
+      "hash": "sha256-JSJ6gypX1bcPJ57f4XIB5DCL2HynhhIlG6pwbJjpVCE="
     }
   }
 }
diff --git a/pkgs/by-name/st/starpls/update.py b/pkgs/by-name/st/starpls/update.py
index c019a893d189..5b397e3d0c00 100755
--- a/pkgs/by-name/st/starpls/update.py
+++ b/pkgs/by-name/st/starpls/update.py
@@ -11,6 +11,7 @@ import httpx
 platforms = {
     "x86_64-linux": "linux-amd64",
     "aarch64-linux": "linux-aarch64",
+    "x86_64-darwin": "darwin-amd64",
     "aarch64-darwin": "darwin-arm64",
 }
 
