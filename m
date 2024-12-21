From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.semi: fix build
Date: Sat, 21 Dec 2024 13:05:30 +0000
Message-ID: <367098.patch.150145b500bf@nixpkgs.nixlore.dev>
In-Reply-To: <367098@nixpkgs.nixlore.dev>
References: <367098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367098/commits/150145b500bf514d7aa50678d7faf9e61b4e8368
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/281814164
---
 .../emacs/elisp-packages/recipes-archive-melpa.json      | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index d7a10da5ee31..241182b919d2 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -111119,14 +111119,15 @@
   "repo": "emacsmirror/semi",
   "unstable": {
    "version": [
-    20170314,
-    1219
+    20241125,
+    2202
    ],
    "deps": [
+    "apel",
     "flim"
    ],
-   "commit": "425098e6a57e7668ba2eeccba31f73e59c3d3a7f",
-   "sha256": "0b9cxz99l1wf9sw9d5aklvmmcklgb94njrrm6g6yp9yl07px46iw"
+   "commit": "6cffd97241d80b73133c5daf8680adb7ce954dd0",
+   "sha256": "1azr2zp5ap5d9ln1qdmc1r2jpscrvi109dq8vgfd62qmbi7lddbz"
   }
  },
  {
