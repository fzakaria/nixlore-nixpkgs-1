From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.prolog-mode: format using nixfmt-rfc-style
Date: Wed, 17 Jul 2024 17:36:14 +0000
Message-ID: <327980.patch.3c37c2e30bf0@nixpkgs.nixlore.dev>
In-Reply-To: <327980@nixpkgs.nixlore.dev>
References: <327980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327980/commits/3c37c2e30bf0e500419f69e7855618588c5cc0cb
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/prolog/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prolog/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prolog/default.nix
index 07d234ae8942..41c9363fbf4a 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prolog/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prolog/default.nix
@@ -1,4 +1,8 @@
-{ lib, melpaBuild, fetchurl }:
+{
+  lib,
+  melpaBuild,
+  fetchurl,
+}:
 
 melpaBuild {
   pname = "prolog-mode";
