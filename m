From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatgpt: 26.1201.41126 -> 26.1204.51411
Date: Fri, 11 Dec 2026 14:17:41 +0000
Message-ID: <600831.patch.545d482a48f2@nixpkgs.nixlore.dev>
In-Reply-To: <600831@nixpkgs.nixlore.dev>
References: <600831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600831/commits/545d482a48f2571b71073bdd36c1af0e80e87cea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eedf8512d3b98bedd2090f3153bf99e255124d32)
---
 pkgs/by-name/ch/chatgpt/package.nix |  6 +++---
 pkgs/by-name/ch/chatgpt/source.json | 30 ++++++++++++++---------------
 2 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
index 43ae04b680cf..17fdec0fd866 100644
--- a/pkgs/by-name/ch/chatgpt/package.nix
+++ b/pkgs/by-name/ch/chatgpt/package.nix
@@ -121,9 +121,9 @@ stdenv.mkDerivation (finalAttrs: {
 
       # Sync its bundled plugins at startup like the read-only Windows runtime, from a writable copy.
       replaceInBundle 1 '.resolve()))return()=>void 0;' '.resolve())&&!1)return()=>void 0;'
-      replaceInBundle 1 '"framework"===(0,' '!0||"framework"===(0,'
-      replaceInBundle -E 1 '\.rename\(([A-Za-z0-9_$]+),([A-Za-z0-9_$]+)\),\2\}finally\{' \
-        '.rename(\1,\2),require("node:child_process").execFileSync("${lib.getExe' coreutils "chmod"}",["-R","u+w",\2]),\2}finally{'
+      replaceInBundle -E 1 '(sync_plugins",await [A-Za-z0-9_$]+\([^,]+,[^,]+,)"framework"===' '\1!0||"framework"==='
+      replaceInBundle -E 1 '\.rename\(([A-Za-z0-9_$]+),([A-Za-z0-9_$]+)\);return ([A-Za-z0-9_$]+)\.throwIfAborted\(\),\2\}catch' \
+        '.rename(\1,\2),require("node:child_process").execFileSync("${lib.getExe' coreutils "chmod"}",["-R","u+w",\2]);return \3.throwIfAborted(),\2}catch'
       # Match codex's dirs::cache_dir() lookup so custom XDG_CACHE_HOME does not fail reserved-marketplace validation.
       replaceInBundle -E 1 'cacheRoot:([A-Za-z0-9_$]+)\(\)\.join\(([A-Za-z0-9_$]+\(\)\.homedir\(\)),"\.cache","codex-runtimes",([A-Za-z0-9_$.]+),"plugins"\)' \
         'cacheRoot:\1().join(\1().isAbsolute(process.env.XDG_CACHE_HOME||"")?process.env.XDG_CACHE_HOME:\1().join(\2,".cache"),"codex-runtimes",\3,"plugins")'
diff --git a/pkgs/by-name/ch/chatgpt/source.json b/pkgs/by-name/ch/chatgpt/source.json
index 1de065e4cc14..5a80bad0c4bb 100644
--- a/pkgs/by-name/ch/chatgpt/source.json
+++ b/pkgs/by-name/ch/chatgpt/source.json
@@ -1,36 +1,36 @@
 {
   "aarch64-darwin": {
-    "version": "26.1201.41126",
+    "version": "26.1204.51411",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.1201.41126.zip",
-      "hash": "sha256-pIQ5JYk+1mBg6LPJrnp39VVrC57fkzSOIv1TMdyAbhM="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.1204.51411.zip",
+      "hash": "sha256-nkG3YsebS7VGPlvHt1zOMAmTlMtET0G+jBuYpEeALw4="
     }
   },
   "aarch64-linux": {
-    "version": "26.1201.41126",
+    "version": "26.1204.51411",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1201.41126_arm64.deb",
-      "hash": "sha256-17tYELT3nFC5y2rx54QatrIC6oWT+A8C4QPWioZgTFs="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1204.51411_arm64.deb",
+      "hash": "sha256-yBz8YfumR52XR/LZQskQ+aAHcbHrcvYDS2Yc/AbHUwU="
     },
     "primaryRuntime": {
-      "version": "26.1205.12249",
+      "version": "26.1209.11451",
       "src": {
-        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1205.12249/codex-primary-runtime-linux-arm64-26.1205.12249.tar.xz",
-        "hash": "sha256-/D7kg2Pnd3k+GskRqbF1LvzM1aAYqt5XhQtw419n6EQ="
+        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1209.11451/codex-primary-runtime-linux-arm64-26.1209.11451.tar.xz",
+        "hash": "sha256-5i+zNo0l6riivaf+pvzHj9IKww5oTVo9uhnJUBvx/+s="
       }
     }
   },
   "x86_64-linux": {
-    "version": "26.1201.41126",
+    "version": "26.1204.51411",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1201.41126_amd64.deb",
-      "hash": "sha256-02rnMWlplgWDMsKwOWHBnnUuXDMBXUJbgGjCX4dpWqY="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1204.51411_amd64.deb",
+      "hash": "sha256-zf9IjMUo1N3PdDVtWoCd3ROejo2Lf0zOPjCaQ5xVOHE="
     },
     "primaryRuntime": {
-      "version": "26.1205.12249",
+      "version": "26.1209.11451",
       "src": {
-        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1205.12249/codex-primary-runtime-linux-x64-26.1205.12249.tar.xz",
-        "hash": "sha256-QRU6W5Ezx94JXGhGwWd/tjHLWzTADBBnKYXmTI8RK+8="
+        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1209.11451/codex-primary-runtime-linux-x64-26.1209.11451.tar.xz",
+        "hash": "sha256-TSx8zJLwC8EyKv4yl+OPE9rAJRcwBksNECCfIMfwVns="
       }
     }
   }
