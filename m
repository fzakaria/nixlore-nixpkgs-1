From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] vimPlugins.nvchad: nvim-treesitter-legacy -> nvim-treesitter
Date: Fri, 11 Dec 2026 17:36:31 +0000
Message-ID: <600928.patch.54f41200d2cb@nixpkgs.nixlore.dev>
In-Reply-To: <600928@nixpkgs.nixlore.dev>
References: <600928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600928/commits/54f41200d2cb3fa4d86f5777a1ca015223a6bbb5
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NvChad/NvChad/commit/6a0715d3f30eca1732ac2120ca5215925b2406c9
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 288ad43f75a2..6efee5554d79 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3190,7 +3190,7 @@ assertNoAdditions {
       notmuch
     ];
 
-    # NOTE: for best user experience, consider installing optional handlers to display attachements within neovim. For instance: [ w3m catimg mupdf-headless pandoc zip ]
+    # NOTE: for best user experience, consider installing optional handlers to display attachments within neovim. For instance: [ w3m catimg mupdf-headless pandoc zip ]
     # See https://github.com/yousefakbar/notmuch.nvim/blob/v0.4.0/lua/notmuch/handlers.lua for supported handlers.
     runtimeDeps = [
       file
@@ -3232,7 +3232,7 @@ assertNoAdditions {
       nvim-cmp
       nvim-lspconfig
       telescope-nvim
-      nvim-treesitter-legacy
+      nvim-treesitter
       nvchad-ui
     ];
     nvimSkipModules = [
