From: "Suvash Thapaliya" <suvash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Update vim plugin lsp-zero-nvim to use the repository default branch (not main)
Date: Tue, 07 Nov 2023 17:22:39 +0000
Message-ID: <266100.patch.03fd68575a70@nixpkgs.nixlore.dev>
In-Reply-To: <266100@nixpkgs.nixlore.dev>
References: <266100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266100/commits/03fd68575a703dea621f924389028e72b1b9265e
X-GitHub-Login: suvash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vim plugin lsp-zero-nvim, has a branch assigned for each release, instead of `main`, the current release branch being `v3.x`. The repository also uses this as the current default branch.
---
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 83de6aabbac3..ff93512e5c17 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -434,7 +434,7 @@ https://github.com/lvimuser/lsp-inlayhints.nvim/,HEAD,
 https://github.com/Issafalcon/lsp-overloads.nvim/,main,
 https://github.com/ahmedkhalf/lsp-rooter.nvim/,,
 https://github.com/nvim-lua/lsp-status.nvim/,,
-https://github.com/VonHeikemen/lsp-zero.nvim/,main,
+https://github.com/VonHeikemen/lsp-zero.nvim/,v3.x,
 https://github.com/nvim-lua/lsp_extensions.nvim/,,
 https://git.sr.ht/~whynothugo/lsp_lines.nvim,,
 https://github.com/ray-x/lsp_signature.nvim/,,
