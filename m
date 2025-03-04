From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.vscodevim.vim: 1.26.1 -> 1.29.0
Date: Tue, 04 Mar 2025 19:54:00 +0000
Message-ID: <387083.patch.8f8c17680bd6@nixpkgs.nixlore.dev>
In-Reply-To: <387083@nixpkgs.nixlore.dev>
References: <387083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387083/commits/8f8c17680bd6244ddefc06d107bf2b4d7c368b96
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/VSCodeVim/Vim/blob/a0407b77027b9f50f8374cebd73b978942e90f77/CHANGELOG.md#v1290-2024-12-04
(cherry picked from commit ed11e43e3db3dadfe7d99f81dcfb551344abd358)
---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index a8827d264daa..d274cdc5ae4f 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5245,8 +5245,8 @@ let
         mktplcRef = {
           name = "vim";
           publisher = "vscodevim";
-          version = "1.26.1";
-          hash = "sha256-zshuABicdkT52Nqj1L2RrfMziBRgO+R15fM32SCnyXI=";
+          version = "1.29.0";
+          hash = "sha256-J3V8SZJZ2LSL8QfdoOtHI1ZDmGDVerTRYP4NZU17SeQ=";
         };
         meta = {
           license = lib.licenses.mit;
