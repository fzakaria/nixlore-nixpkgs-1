From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins: resolve github repository redirects
Date: Sat, 10 May 2025 18:20:53 +0000
Message-ID: <405956.patch.d93c9fd70f39@nixpkgs.nixlore.dev>
In-Reply-To: <405956@nixpkgs.nixlore.dev>
References: <405956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405956/commits/d93c9fd70f397fefdf51d5fe2707b09175493ad6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 1cb7a70d32c5..45abf0b083d9 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -582,7 +582,7 @@ https://github.com/williamboman/mason-lspconfig.nvim/,HEAD,
 https://github.com/jay-babu/mason-null-ls.nvim/,HEAD,
 https://github.com/jay-babu/mason-nvim-dap.nvim/,HEAD,
 https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim/,HEAD,
-https://github.com/williamboman/mason.nvim/,HEAD,
+https://github.com/mason-org/mason.nvim/,HEAD,
 https://github.com/vim-scripts/matchit.zip/,,
 https://github.com/marko-cerovac/material.nvim/,,
 https://github.com/kaicataldo/material.vim/,HEAD,
