From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.texpresso: format using nixfmt-rfc-style
Date: Wed, 17 Jul 2024 17:05:21 +0000
Message-ID: <327973.patch.337b4af74b3e@nixpkgs.nixlore.dev>
In-Reply-To: <327973@nixpkgs.nixlore.dev>
References: <327973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327973/commits/337b4af74b3e43f4d1b91f84985896bde88f07f3
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/texpresso/default.nix   | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/texpresso/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/texpresso/default.nix
index 87863dd276ad..ca83eb04a336 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/texpresso/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/texpresso/default.nix
@@ -1,6 +1,7 @@
-{ lib
-, melpaBuild
-, texpresso
+{
+  lib,
+  melpaBuild,
+  texpresso,
 }:
 melpaBuild {
   pname = "texpresso";
