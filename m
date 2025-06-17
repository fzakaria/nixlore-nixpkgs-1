From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] vimPlugins: resolve github repository redirects
Date: Tue, 17 Jun 2025 13:54:20 +0000
Message-ID: <417546.patch.0da09015eae1@nixpkgs.nixlore.dev>
In-Reply-To: <417546@nixpkgs.nixlore.dev>
References: <417546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417546/commits/0da09015eae12563669d224ade482fec6c41cf7b
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index b6d004ea7b52..cf13e4e1188d 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1089,7 +1089,7 @@ https://github.com/vim-scripts/taglist.vim/,,
 https://github.com/luckasRanarison/tailwind-tools.nvim/,HEAD,
 https://github.com/themaxmarchuk/tailwindcss-colors.nvim/,HEAD,
 https://github.com/wellle/targets.vim/,,
-https://github.com/tools-life/taskwiki/,,
+https://github.com/tbabej/taskwiki/,,
 https://github.com/tomtom/tcomment_vim/,,
 https://github.com/nvim-telekasten/telekasten.nvim/,,
 https://github.com/GustavoKatel/telescope-asynctasks.nvim/,,
