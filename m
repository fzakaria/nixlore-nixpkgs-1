From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] emacs.pkgs.casual: fix build
Date: Thu, 10 Jul 2025 16:48:17 +0000
Message-ID: <424100.patch.a26c807e9b52@nixpkgs.nixlore.dev>
In-Reply-To: <424100@nixpkgs.nixlore.dev>
References: <424100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424100/commits/a26c807e9b528b5bdc33d88a2cdbf7db003c328d
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nix-community.org/build/6419231
---
 .../elisp-packages/recipes-archive-melpa.json      | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index e85b31a74d3c..6efcc4f3966f 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -11567,26 +11567,26 @@
   "repo": "kickingvegas/casual",
   "unstable": {
    "version": [
-    20250707,
-    2046
+    20250709,
+    1922
    ],
    "deps": [
     "transient"
    ],
-   "commit": "c7866a70b3e0689d58990b6903abaca2891e195c",
-   "sha256": "1jf12j92h88a624lg9vg82xf3djij3xkac9ycj5vavkypb6jnih2"
+   "commit": "a587b65b5e04003410610c1d264cf5f7d6bdf32a",
+   "sha256": "0vdgm2c3rbda1zhjmwd52kp3srd1wgqrzzl3iaz7rp2g271bwih0"
   },
   "stable": {
    "version": [
     2,
     7,
-    0
+    1
    ],
    "deps": [
     "transient"
    ],
-   "commit": "c7866a70b3e0689d58990b6903abaca2891e195c",
-   "sha256": "1jf12j92h88a624lg9vg82xf3djij3xkac9ycj5vavkypb6jnih2"
+   "commit": "a587b65b5e04003410610c1d264cf5f7d6bdf32a",
+   "sha256": "0vdgm2c3rbda1zhjmwd52kp3srd1wgqrzzl3iaz7rp2g271bwih0"
   }
  },
  {
