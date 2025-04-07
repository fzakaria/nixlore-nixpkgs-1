From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs.pkgs.hyperdrive: 20250331.427 -> 20250406.2225
Date: Mon, 07 Apr 2025 06:07:50 +0000
Message-ID: <396739.patch.d8f19542dcf1@nixpkgs.nixlore.dev>
In-Reply-To: <396739@nixpkgs.nixlore.dev>
References: <396739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396739/commits/d8f19542dcf121ab7ea3816632184c96f8b0f3dc
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix https://hydra.nix-community.org/build/4641165
---
 .../emacs/elisp-packages/recipes-archive-melpa.json       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 6e40bc10a938..9e9ff594aa3e 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -61884,8 +61884,8 @@
   "repo": "ushin/hyperdrive.el",
   "unstable": {
    "version": [
-    20250331,
-    427
+    20250406,
+    2225
    ],
    "deps": [
     "compat",
@@ -61896,8 +61896,8 @@
     "taxy-magit-section",
     "transient"
    ],
-   "commit": "1784ae20556990d205360463f069aba319c25909",
-   "sha256": "05p9avasp7nx1wx5mvc5rj85j1n28hw1ibwag0gbxrnpxvrbqvzr"
+   "commit": "42048ef8bc7e568f9f1e1fa82c9f70b06a4d574d",
+   "sha256": "07fvdzd93836msaxpw9rk0sdrxpm29fn2zk22ln91v7s9aazjd3w"
   },
   "stable": {
    "version": [
