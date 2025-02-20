From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] emacsPackages.magit-svn: fix build
Date: Thu, 20 Feb 2025 03:44:23 +0000
Message-ID: <383547.patch.70c7526514c3@nixpkgs.nixlore.dev>
In-Reply-To: <383547@nixpkgs.nixlore.dev>
References: <383547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383547/commits/70c7526514c3d3323c3262211aa7ab9e0e0edb07
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nix-community.org/build/3134861
---
 .../elisp-packages/recipes-archive-melpa.json    | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index cd6e6924f000..7eaeaeef87d1 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -76110,28 +76110,30 @@
   "repo": "emacsorphanage/magit-svn",
   "unstable": {
    "version": [
-    20220314,
-    1451
+    20250210,
+    1141
    ],
    "deps": [
+    "dash",
     "magit",
     "transient"
    ],
-   "commit": "b8277081db90977247ae3900ea6afeb0ca644d36",
-   "sha256": "1ywwylxasgyk6gldypvbn6hlbmkp24rx6kcd0qvxsp39bbd0in50"
+   "commit": "ca637c648835eddbeb277cc8089d3ffd6f75ae13",
+   "sha256": "sha256-p+uDl+TUStmtbiPk64oRAbvni0LADklStClHgD5OgXQ="
   },
   "stable": {
    "version": [
     2,
     2,
-    3
+    4
    ],
    "deps": [
+    "dash",
     "magit",
     "transient"
    ],
-   "commit": "350493217afdb7637564e089f475909adecd9208",
-   "sha256": "1v1y4fir1plz4kj0cvkcd29wibli4dw7vp4fmbxq4df76d8iy8yd"
+   "commit": "ca637c648835eddbeb277cc8089d3ffd6f75ae13",
+   "sha256": "0x419qz80ir9ni94j3n08a5ygfq1265fpr13dsnxjjnlwjbq7sx7"
   }
  },
  {
