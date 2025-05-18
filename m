From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] racket, racket-minimal: 8.16 -> 8.17
Date: Sun, 18 May 2025 04:14:27 +0000
Message-ID: <408242.patch.31fb64851e75@nixpkgs.nixlore.dev>
In-Reply-To: <408242@nixpkgs.nixlore.dev>
References: <408242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408242/commits/31fb64851e752b18fc9fbda1af6b94fce7c23e1e
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/racket/manifest.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/racket/manifest.json b/pkgs/development/interpreters/racket/manifest.json
index 022680c991ab..e7250d32f99d 100644
--- a/pkgs/development/interpreters/racket/manifest.json
+++ b/pkgs/development/interpreters/racket/manifest.json
@@ -1,11 +1,11 @@
 {
-  "version": "8.16",
+  "version": "8.17",
   "full": {
-    "filename": "racket-8.16-src.tgz",
-    "sha256": "b233a968f4a561f7b005ce06f2c4c29428562f308c1a04d28e2e2286f6b945c3"
+    "filename": "racket-8.17-src.tgz",
+    "sha256": "44431395138f7b8c5e67d416ff063b8fb6ce056f4c4f0fda27b7b1ec58bfa33b"
   },
   "minimal": {
-    "filename": "racket-minimal-8.16-src.tgz",
-    "sha256": "4e727db75574ab11d6bec7af5e5d72a084fa7f662e200c35d5bc200772f5ce96"
+    "filename": "racket-minimal-8.17-src.tgz",
+    "sha256": "4acb365869290881fa07c69588cfa8b2dc1000bdc69955d70964b0b1e76b71ba"
   }
 }
