From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vimPlugins.render-markdown-nvim: fix naming
Date: Mon, 23 Sep 2024 23:46:08 +0000
Message-ID: <344088.patch.355b2638f813@nixpkgs.nixlore.dev>
In-Reply-To: <344088@nixpkgs.nixlore.dev>
References: <344088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344088/commits/355b2638f8136ce3c037df7e0ea45b03160e250a
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vim plugin was migrated to new name,
but generated plugins list maintained old name.

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 pkgs/applications/editors/vim/plugins/generated.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 4464302dde13..d49ee94c86df 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -18432,8 +18432,8 @@ final: prev:
     meta.homepage = "https://github.com/shaunsingh/moonlight.nvim/";
   };
 
-  render-markdown = buildVimPlugin {
-    pname = "render-markdown";
+  render-markdown-nvim = buildVimPlugin {
+    pname = "render-markdown-nvim";
     version = "2024-09-15";
     src = fetchFromGitHub {
       owner = "MeanderingProgrammer";
