From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] emacs.pkgs.pdd: 20250530.1619 -> 20250531.1253
Date: Sat, 31 May 2025 04:48:37 +0000
Message-ID: <412569.patch.925027297a43@nixpkgs.nixlore.dev>
In-Reply-To: <412569@nixpkgs.nixlore.dev>
References: <412569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412569/commits/925027297a43a66b6f16c87bb13cf7bc20b6014a
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build failure https://hydra.nix-community.org/build/5750809
---
 .../emacs/elisp-packages/recipes-archive-melpa.json       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index eb439c583b69..cdeb47ca8681 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -98932,11 +98932,11 @@
   "repo": "lorniu/pdd.el",
   "unstable": {
    "version": [
-    20250530,
-    1619
+    20250531,
+    1253
    ],
-   "commit": "34963a26443270fa0d409c3bd900ab7dae92523a",
-   "sha256": "0j6lj9jln14gmdfxd4zwpvah49jf1sr195ih6f1b2pvl059d9q6z"
+   "commit": "cf45dccead3895463d284dda135d1236fb5d760d",
+   "sha256": "03nwfq96zy1qy5a88nc7njnw9xrgp8qfllzxv6bb1c36kpb9wbpn"
   }
  },
  {
