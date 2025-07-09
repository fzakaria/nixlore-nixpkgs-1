From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] emacs.pkgs.doom-modeline-now-playing: 20250707.950 -> 20250710.1417
Date: Wed, 09 Jul 2025 14:29:50 +0000
Message-ID: <423799.patch.920b8495de79@nixpkgs.nixlore.dev>
In-Reply-To: <423799@nixpkgs.nixlore.dev>
References: <423799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423799/commits/920b8495de7959830a278bc5a841a89c16c1534a
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes https://hydra.nix-community.org/build/6417920.
---
 .../emacs/elisp-packages/recipes-archive-melpa.json   | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index a65e254a6276..1da060b6d240 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -27278,11 +27278,14 @@
   "repo": "elken/doom-modeline-now-playing",
   "unstable": {
    "version": [
-    20250707,
-    950
+    20250710,
+    1417
+   ],
+   "deps": [
+     "doom-modeline"
    ],
-   "commit": "ba1619e98e011dabb24450db3e2e125bcce02a19",
-   "sha256": "0i8gdmfvw68qd8n3350jk4ndpzlldqrd5s4j8hlfdn1gcblr6k33"
+   "commit": "684bfde0b88a2cb31dd824216608ecbc2eb00c8b",
+   "sha256": "0ky4fhybl9181x4dw5siv459vryvv8gm8zv7y2pksgrsh2ya9r1i"
   },
   "stable": {
    "version": [
