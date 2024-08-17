From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] emacsPackages.session-management-for-emacs: format with nixfmt-rfc-style
Date: Sat, 17 Aug 2024 16:48:43 +0000
Message-ID: <335420.patch.60d07073580b@nixpkgs.nixlore.dev>
In-Reply-To: <335420@nixpkgs.nixlore.dev>
References: <335420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335420/commits/60d07073580b24f289369f0b8f5eb0cf8e377826
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../session-management-for-emacs/package.nix             | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix
index ab2dfb7212c3..5d6b413434dc 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix
@@ -1,4 +1,8 @@
-{ melpaBuild, fetchzip, lib }:
+{
+  melpaBuild,
+  fetchzip,
+  lib,
+}:
 
 melpaBuild rec {
   pname = "session-management-for-emacs";
@@ -11,7 +15,8 @@ melpaBuild rec {
   };
 
   meta = with lib; {
-    /* installation: add to your ~/.emacs
+    /*
+      installation: add to your ~/.emacs
       (require 'session)
       (add-hook 'after-init-hook 'session-initialize)
     */
