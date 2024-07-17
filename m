From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.prisma-mode: format using nixfmt-rfc-style
Date: Wed, 17 Jul 2024 13:34:59 +0000
Message-ID: <327920.patch.53caec797a4e@nixpkgs.nixlore.dev>
In-Reply-To: <327920@nixpkgs.nixlore.dev>
References: <327920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327920/commits/53caec797a4e9560c07e8a49dc6e9db60ca57182
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/prisma-mode/default.nix              | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prisma-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prisma-mode/default.nix
index b1fda9bf08e6..41ce7957e758 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prisma-mode/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prisma-mode/default.nix
@@ -1,7 +1,8 @@
-{ lib
-, fetchFromGitHub
-, melpaBuild
-, js2-mode
+{
+  lib,
+  fetchFromGitHub,
+  melpaBuild,
+  js2-mode,
 }:
 
 melpaBuild {
