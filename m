From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vimPlugins.vim-markdown-composer: mark broken
Date: Wed, 09 Jul 2025 19:06:30 +0000
Message-ID: <423869.patch.0536bc807ff6@nixpkgs.nixlore.dev>
In-Reply-To: <423869@nixpkgs.nixlore.dev>
References: <423869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423869/commits/0536bc807ff6770f2e1ea37c559ddf8455da42a6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken for a bit and no one maintaining it.

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../vim/plugins/non-generated/vim-markdown-composer/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim-markdown-composer/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vim-markdown-composer/default.nix
index eab1edbb7e17..924d1c12d4cb 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vim-markdown-composer/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vim-markdown-composer/default.nix
@@ -46,5 +46,7 @@ vimUtils.buildVimPlugin {
 
   meta = {
     homepage = "https://github.com/euclio/vim-markdown-composer/";
+    # rust build error
+    broken = true;
   };
 }
