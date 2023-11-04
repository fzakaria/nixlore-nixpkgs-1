From: "Jayson Henkel" <jayson.henkel@split-horizon.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update vim-plugin-names adding gitlab duo
Date: Sat, 04 Nov 2023 06:32:19 +0000
Message-ID: <265398.patch.3f00e75bfbec@nixpkgs.nixlore.dev>
In-Reply-To: <265398@nixpkgs.nixlore.dev>
References: <265398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265398/commits/3f00e75bfbecc017b1cd458b0c3e022cc14946e3
X-GitHub-Login: Deep-Six
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding gitlab duo as per instructions from Nix Hour #50
---
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 514eda395c4e..af5b56e6fbe0 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -598,6 +598,7 @@ https://github.com/neovimhaskell/nvim-hs.vim/,,
 https://github.com/mfussenegger/nvim-jdtls/,,
 https://github.com/gennaro-tedesco/nvim-jqx/,,
 https://gitlab.com/usmcamp0811/nvim-julia-autotest,HEAD,
+https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim/,,
 https://github.com/ethanholz/nvim-lastplace/,HEAD,
 https://github.com/kosayoda/nvim-lightbulb/,,
 https://github.com/josa42/nvim-lightline-lsp/,,
