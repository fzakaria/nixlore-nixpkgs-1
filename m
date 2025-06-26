From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vimPlugins: resolve github repository redirects
Date: Thu, 26 Jun 2025 02:02:47 +0000
Message-ID: <420092.patch.8a470b665629@nixpkgs.nixlore.dev>
In-Reply-To: <420092@nixpkgs.nixlore.dev>
References: <420092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420092/commits/8a470b665629db88e2814d91130a76a5e53fedc6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 265b22391de2..1c7cc3e95779 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -343,7 +343,7 @@ https://github.com/Bekaboo/dropbar.nvim/,HEAD,
 https://github.com/earthly/earthly.vim/,HEAD,
 https://github.com/GustavEikaas/easy-dotnet.nvim/,HEAD,
 https://github.com/Shougo/echodoc.vim/,,
-https://github.com/t3ntxcl3s/ecolog.nvim/,HEAD,
+https://github.com/ssstba/ecolog.nvim/,HEAD,
 https://github.com/sainnhe/edge/,,
 https://github.com/geldata/edgedb-vim/,,
 https://github.com/folke/edgy.nvim/,HEAD,
