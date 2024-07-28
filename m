From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.ligo-mode: 1.7.1-unstable-2024-07-17 -> 1.7.0-unstable-2024-07-27
Date: Sun, 28 Jul 2024 17:11:14 +0000
Message-ID: <330690.patch.a93750fceced@nixpkgs.nixlore.dev>
In-Reply-To: <330690@nixpkgs.nixlore.dev>
References: <330690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330690/commits/a93750fceced9a76f79e56828a40dddeb1116c8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/ligo-mode/default.nix    | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/default.nix
index 7c9df31e5c28..2f988c3dcf84 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/default.nix
@@ -7,13 +7,13 @@
 
 melpaBuild {
   pname = "ligo-mode";
-  version = "1.7.1-unstable-2024-07-17";
+  version = "1.7.0-unstable-2024-07-27";
 
   src = fetchFromGitLab {
     owner = "ligolang";
     repo = "ligo";
-    rev = "09afc3ff3dd9c88b2dfbc563278a78a099b39902";
-    hash = "sha256-AX0zZljZPrfBlpdgCNuiq0JaYpHcVBdHHZ9jM31LlQs=";
+    rev = "8e31c2851fb722bba177f6e372eb69783e5c03b1";
+    hash = "sha256-8qADbo+7ASLlWEkNG0lPMIPoQnHOwyQipnBzImkELwc=";
   };
 
   files = ''("tools/emacs/ligo-mode.el")'';
