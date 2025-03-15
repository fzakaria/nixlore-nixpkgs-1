From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] emacs.pkgs.org-link-beautify: fix build
Date: Sat, 15 Mar 2025 15:01:27 +0000
Message-ID: <390155.patch.9d76fdbec0f0@nixpkgs.nixlore.dev>
In-Reply-To: <390155@nixpkgs.nixlore.dev>
References: <390155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390155/commits/9d76fdbec0f09e9470d980188881812528d20c3f
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nix-community.org/build/4188827
---
 .../emacs/elisp-packages/recipes-archive-melpa.json       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 988e574a7ddc..44e8c80f489b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -90984,15 +90984,15 @@
   "url": "https://repo.or.cz/org-link-beautify.git",
   "unstable": {
    "version": [
-    20250313,
-    929
+    20250314,
+    2312
    ],
    "deps": [
     "nerd-icons",
     "qrencode"
    ],
-   "commit": "a1eedcee788e0484df13dd54940f47b4c98c1761",
-   "sha256": "124bliixzcwlv2pn822amhrhlmij4g858fzazi01sq33dx09ln34"
+   "commit": "a8e4c53b5890780b1ce5ddd2b009c80d94c4378a",
+   "sha256": "1ipv16hcm52ba81rnl9wzvkfsamc1bcv6z0g6x2y9gyl47llvrnr"
   },
   "stable": {
    "version": [
