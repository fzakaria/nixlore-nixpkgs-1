From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.urweb-mode: format using nixfmt-rfc-style
Date: Wed, 17 Jul 2024 17:22:03 +0000
Message-ID: <327977.patch.8e0546503a04@nixpkgs.nixlore.dev>
In-Reply-To: <327977@nixpkgs.nixlore.dev>
References: <327977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327977/commits/8e0546503a04dc2414bd87b6fd32721794ec692e
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/urweb-mode/default.nix            | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/urweb-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/urweb-mode/default.nix
index 4a407c454085..d5b597bdf47b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/urweb-mode/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/urweb-mode/default.nix
@@ -1,8 +1,9 @@
-{ lib
-, melpaBuild
-, urweb
-, cl-lib
-, flycheck
+{
+  lib,
+  melpaBuild,
+  urweb,
+  cl-lib,
+  flycheck,
 }:
 
 melpaBuild {
