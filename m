From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.font-lock-plus: format using nixfmt-rfc-style
Date: Wed, 17 Jul 2024 17:57:07 +0000
Message-ID: <327984.patch.bc466268d5a9@nixpkgs.nixlore.dev>
In-Reply-To: <327984@nixpkgs.nixlore.dev>
References: <327984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327984/commits/bc466268d5a9214880157f45a193e85047a5b934
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/font-lock-plus/default.nix             | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/font-lock-plus/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/font-lock-plus/default.nix
index 4182f43c2269..1360d3bff7f7 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/font-lock-plus/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/font-lock-plus/default.nix
@@ -1,6 +1,7 @@
-{ lib
-, fetchFromGitHub
-, melpaBuild
+{
+  lib,
+  fetchFromGitHub,
+  melpaBuild,
 }:
 
 melpaBuild {
