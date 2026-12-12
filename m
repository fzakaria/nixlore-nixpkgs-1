From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatgpt: 26.1204.51411 -> 26.1209.32027
Date: Sat, 12 Dec 2026 18:51:46 +0000
Message-ID: <601469.patch.e746631e7106@nixpkgs.nixlore.dev>
In-Reply-To: <601469@nixpkgs.nixlore.dev>
References: <601469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601469/commits/e746631e710611409f572030d5d672080d7216f1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e220aa3c79a7214d3a5e9569a0bf0103ce7da122)
---
 pkgs/by-name/ch/chatgpt/source.json | 30 ++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ch/chatgpt/source.json b/pkgs/by-name/ch/chatgpt/source.json
index 5a80bad0c4bb..44490279edfb 100644
--- a/pkgs/by-name/ch/chatgpt/source.json
+++ b/pkgs/by-name/ch/chatgpt/source.json
@@ -1,36 +1,36 @@
 {
   "aarch64-darwin": {
-    "version": "26.1204.51411",
+    "version": "26.1209.32027",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.1204.51411.zip",
-      "hash": "sha256-nkG3YsebS7VGPlvHt1zOMAmTlMtET0G+jBuYpEeALw4="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.1209.32027.zip",
+      "hash": "sha256-iVOyQiVXu5ty2BdLfIR1u7PTYma4i9FCF4ts3+O1wpw="
     }
   },
   "aarch64-linux": {
-    "version": "26.1204.51411",
+    "version": "26.1209.32027",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1204.51411_arm64.deb",
-      "hash": "sha256-yBz8YfumR52XR/LZQskQ+aAHcbHrcvYDS2Yc/AbHUwU="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1209.32027_arm64.deb",
+      "hash": "sha256-IwLN6BFPzPVkx0gH7i+57fP3I/6VQB8u6KcXjBeYmBs="
     },
     "primaryRuntime": {
-      "version": "26.1209.11451",
+      "version": "26.1210.11222",
       "src": {
-        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1209.11451/codex-primary-runtime-linux-arm64-26.1209.11451.tar.xz",
-        "hash": "sha256-5i+zNo0l6riivaf+pvzHj9IKww5oTVo9uhnJUBvx/+s="
+        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1210.11222/codex-primary-runtime-linux-arm64-26.1210.11222.tar.xz",
+        "hash": "sha256-3xX44CUPqA4P2y4DvbOcF//nYuuyM9Vm07ZL991B7qs="
       }
     }
   },
   "x86_64-linux": {
-    "version": "26.1204.51411",
+    "version": "26.1209.32027",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1204.51411_amd64.deb",
-      "hash": "sha256-zf9IjMUo1N3PdDVtWoCd3ROejo2Lf0zOPjCaQ5xVOHE="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1209.32027_amd64.deb",
+      "hash": "sha256-g11ucJ+moXHLZvdMSyBMCAUFOdydc5Y/MM2eHLT3U2E="
     },
     "primaryRuntime": {
-      "version": "26.1209.11451",
+      "version": "26.1210.11222",
       "src": {
-        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1209.11451/codex-primary-runtime-linux-x64-26.1209.11451.tar.xz",
-        "hash": "sha256-TSx8zJLwC8EyKv4yl+OPE9rAJRcwBksNECCfIMfwVns="
+        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1210.11222/codex-primary-runtime-linux-x64-26.1210.11222.tar.xz",
+        "hash": "sha256-89wvE9QvJOpdH3S4yk/lWYxATr7wPZTp9wFsNIeSVYM="
       }
     }
   }
