From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] racket: 8.14 -> 8.15
Date: Sat, 14 Dec 2024 14:18:21 +0000
Message-ID: <365194.patch.0babbe77c4a8@nixpkgs.nixlore.dev>
In-Reply-To: <365194@nixpkgs.nixlore.dev>
References: <365194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365194/commits/0babbe77c4a8271c4af59de84fee5966c518d748
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release note: https://blog.racket-lang.org/2024/11/racket-v8-15.html

Close #360765.
---
 pkgs/development/interpreters/racket/manifest.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/racket/manifest.json b/pkgs/development/interpreters/racket/manifest.json
index 2870cfa3cb05..adb19437139a 100644
--- a/pkgs/development/interpreters/racket/manifest.json
+++ b/pkgs/development/interpreters/racket/manifest.json
@@ -1,11 +1,11 @@
 {
-  "version": "8.14",
+  "version": "8.15",
   "full": {
-    "filename": "racket-8.14-src.tgz",
-    "sha256": "aab8cc0db336ed2d382803c708ad55a95fc52a4436c912f616f7c49d4845ae2c"
+    "filename": "racket-8.15-src.tgz",
+    "sha256": "602b848459daf1b2222a46a9094e85ae2d28e480067219957fa46af8400e1233"
   },
   "minimal": {
-    "filename": "racket-minimal-8.14-src.tgz",
-    "sha256": "fc1867c88c38410d9a30a5bc143265b1a9525b7a532ea3fbe025c9d79b5de6ca"
+    "filename": "racket-minimal-8.15-src.tgz",
+    "sha256": "1ac132c56bc52312049fa4f0849237f66713e8e0a7ab6c4780504633ee8f1dc3"
   }
 }
