From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] emacs.pkgs.org-vcard: 20250708.814 -> 20250710.1155
Date: Wed, 09 Jul 2025 14:29:49 +0000
Message-ID: <423799.patch.3220b45adfd1@nixpkgs.nixlore.dev>
In-Reply-To: <423799@nixpkgs.nixlore.dev>
References: <423799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423799/commits/3220b45adfd133df1cf850d9294d723cc24a62b0
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes https://hydra.nix-community.org/build/6420779.
---
 .../emacs/elisp-packages/recipes-archive-melpa.json       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 6efcc4f3966f..a65e254a6276 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -94615,11 +94615,11 @@
   "repo": "pinoaffe/org-vcard",
   "unstable": {
    "version": [
-    20250708,
-    814
+    20250710,
+    1155
    ],
-   "commit": "c438da390db9e5ad9e42b699aeaebe359ed7d9c2",
-   "sha256": "1c035xpvgdyjvmdpdk2mbv7vsch3mhwy54mmnbwlanjkpsld5l9v"
+   "commit": "92efba59824244defd4165ad0d65d53c882db209",
+   "sha256": "1s7ba46jmdi2j68yvvxc1rcmpq158wsqx04gc3anlb0m4agfjma1"
   },
   "stable": {
    "version": [
