From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins: resolve github repository redirects
Date: Sat, 17 May 2025 22:33:19 +0000
Message-ID: <408176.patch.e731a4f9f0f9@nixpkgs.nixlore.dev>
In-Reply-To: <408176@nixpkgs.nixlore.dev>
References: <408176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408176/commits/e731a4f9f0f92c7c4c633dcd698196368f0bfb37
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index f67ff48cfcbd..6f39a6589ad6 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -583,7 +583,7 @@ https://github.com/tadmccorkle/markdown.nvim/,HEAD,
 https://github.com/David-Kunz/markid/,HEAD,
 https://github.com/chentoast/marks.nvim/,,
 https://github.com/OXY2DEV/markview.nvim/,HEAD,
-https://github.com/williamboman/mason-lspconfig.nvim/,HEAD,
+https://github.com/mason-org/mason-lspconfig.nvim/,HEAD,
 https://github.com/jay-babu/mason-null-ls.nvim/,HEAD,
 https://github.com/jay-babu/mason-nvim-dap.nvim/,HEAD,
 https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim/,HEAD,
