From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.gotest-ts: fix build
Date: Tue, 07 Jan 2025 12:30:50 +0000
Message-ID: <371772.patch.c923e301bbb5@nixpkgs.nixlore.dev>
In-Reply-To: <371772@nixpkgs.nixlore.dev>
References: <371772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371772/commits/c923e301bbb52034471b0d2336ae23ac311c15c2
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/recipes-archive-melpa.json       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 46c80fddaf4c..05d82f1ebf3a 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -51982,14 +51982,14 @@
   "repo": "chmouel/gotest-ts.el",
   "unstable": {
    "version": [
-    20241209,
-    1346
+    20250107,
+    1017
    ],
    "deps": [
     "gotest"
    ],
-   "commit": "673f4907ff9f095a62e41701d0f297b5ad05d5b0",
-   "sha256": "1k4q80q5xa55v6qir5vljrcr03yrxx6apl45adcnd0wd5rlqwy32"
+   "commit": "ede3685388e76ed379b184cc62275bcdf819f104",
+   "sha256": "1lpy33d65cdxk6sqpsirijmyng7h5v4a397q11h16br14vpx47i8"
   }
  },
  {
