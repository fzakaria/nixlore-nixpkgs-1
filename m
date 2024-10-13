From: "miyu" <miyu@allthingslinux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] nixfmt.
Date: Sun, 13 Oct 2024 10:21:31 +0000
Message-ID: <348231.patch.bb9cf5f8379e@nixpkgs.nixlore.dev>
In-Reply-To: <348231@nixpkgs.nixlore.dev>
References: <348231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348231/commits/bb9cf5f8379e6a962100c75dcba0026b3cfd80c3
X-GitHub-Login: fndov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixedit/default.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/nix/nixedit/default.nix b/pkgs/tools/nix/nixedit/default.nix
index cad3382f1415..c961b08f1320 100644
--- a/pkgs/tools/nix/nixedit/default.nix
+++ b/pkgs/tools/nix/nixedit/default.nix
@@ -1,16 +1,16 @@
 {
-  lib
-, stdenv
-, fetchFromGitHub
-, bash
-, fzf
-, jq
-, micro
-, git
-, nix-tree
-, coreutils
-, makeWrapper
-, dialog
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bash,
+  fzf,
+  jq,
+  micro,
+  git,
+  nix-tree,
+  coreutils,
+  makeWrapper,
+  dialog,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
