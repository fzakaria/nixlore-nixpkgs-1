From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.acm: format using nixfmt-rfc-style
Date: Wed, 17 Jul 2024 14:16:07 +0000
Message-ID: <327928.patch.72357dfdaa4b@nixpkgs.nixlore.dev>
In-Reply-To: <327928@nixpkgs.nixlore.dev>
References: <327928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327928/commits/72357dfdaa4ba4d831adc97b63ded7b4f6abe14a
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/acm/default.nix            | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm/default.nix
index 01de5a356796..1e411af1a871 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm/default.nix
@@ -1,7 +1,8 @@
-{ lib
-, melpaBuild
-, lsp-bridge
-, yasnippet
+{
+  lib,
+  melpaBuild,
+  lsp-bridge,
+  yasnippet,
 }:
 
 melpaBuild {
@@ -10,9 +11,7 @@ melpaBuild {
 
   src = lsp-bridge.src;
 
-  packageRequires = [
-    yasnippet
-  ];
+  packageRequires = [ yasnippet ];
 
   files = ''("acm/*.el" "acm/icons")'';
 
@@ -20,6 +19,9 @@ melpaBuild {
     description = "Asynchronous Completion Menu";
     homepage = "https://github.com/manateelazycat/lsp-bridge";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ fxttr kira-bruneau ];
+    maintainers = with lib.maintainers; [
+      fxttr
+      kira-bruneau
+    ];
   };
 }
