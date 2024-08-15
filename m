From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update doc/languages-frameworks/vim.section.md
Date: Thu, 15 Aug 2024 17:33:08 +0000
Message-ID: <334913.patch.22213386644f@nixpkgs.nixlore.dev>
In-Reply-To: <334913@nixpkgs.nixlore.dev>
References: <334913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334913/commits/22213386644febba276a7571f9df29cb54ab5fbe
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Marc Jakobi <mrcjkb89@outlook.com>
---
 doc/languages-frameworks/vim.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
index 22d0db354d09..5a9144792d19 100644
--- a/doc/languages-frameworks/vim.section.md
+++ b/doc/languages-frameworks/vim.section.md
@@ -236,7 +236,7 @@ Finally, there are some plugins that are also packaged in nodePackages because t
 
 Some plugins require specific configuration to work. We choose not to
 patch those plugins but expose the necessary configuration under
-`PLUGIN.passthru.initLua` for neovim plugins. For instance, the `unicode-vim`
+`PLUGIN.passthru.initLua` for neovim plugins. For instance, the `unicode-vim` plugin
 needs the path towards a unicode database so we expose the following snippet `vim.g.Unicode_data_directory="${self.unicode-vim}/autoload/unicode"` under `vimPlugins.unicode-vim.passthru.initLua`.
 
 
