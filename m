From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] vimPlugins.vim-markdown-composer: mark broken
Date: Thu, 10 Jul 2025 16:48:56 +0000
Message-ID: <424100.patch.0536bc807ff6@nixpkgs.nixlore.dev>
In-Reply-To: <424100@nixpkgs.nixlore.dev>
References: <424100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424100/commits/0536bc807ff6770f2e1ea37c559ddf8455da42a6
X-GitHub-Login: jmbaur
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
