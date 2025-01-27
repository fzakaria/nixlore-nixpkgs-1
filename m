From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] emacsPackages.password-store-menu: fix build
Date: Mon, 27 Jan 2025 09:04:35 +0000
Message-ID: <377253.patch.722bdaab1528@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/722bdaab152874699081166ad341c2c1c151fd3f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nix-community.org/build/2823417
---
 .../elisp-packages/recipes-archive-melpa.json | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index d2fae9014b14..9fa1a043c0a7 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -97273,26 +97273,28 @@
   "repo": "rjekker/password-store-menu",
   "unstable": {
    "version": [
-    20250120,
-    1455
+    20250127,
+    1459
    ],
    "deps": [
-    "password-store"
+    "password-store",
+    "transient"
    ],
-   "commit": "479c5c6e09ee57ff3737cb69d744acbcc81725ea",
-   "sha256": "01q2kfwd9axaxam4wrnd5sq2swdvfswlmann1bfiv1jhswhhvd09"
+   "commit": "bb765da3d519d87306e13e983bc2847d3abe84a1",
+   "sha256": "02sqwhqgyrw8rgwfhxz0pmiibiq2y8iafxaf9g6vwgcygiq2bnk6"
   },
   "stable": {
    "version": [
     1,
     1,
-    0
+    1
    ],
    "deps": [
-    "password-store"
+    "password-store",
+    "transient"
    ],
-   "commit": "479c5c6e09ee57ff3737cb69d744acbcc81725ea",
-   "sha256": "01q2kfwd9axaxam4wrnd5sq2swdvfswlmann1bfiv1jhswhhvd09"
+   "commit": "bb765da3d519d87306e13e983bc2847d3abe84a1",
+   "sha256": "02sqwhqgyrw8rgwfhxz0pmiibiq2y8iafxaf9g6vwgcygiq2bnk6"
   }
  },
  {
