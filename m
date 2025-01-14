From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Update doc/languages-frameworks/neovim.section.md
Date: Tue, 14 Jan 2025 18:39:39 +0000
Message-ID: <373805.patch.621ba876a112@nixpkgs.nixlore.dev>
In-Reply-To: <373805@nixpkgs.nixlore.dev>
References: <373805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373805/commits/621ba876a11211248b9ba410f5107d9bda7d4738
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Austin Horstman <khaneliman12@gmail.com>
---
 doc/languages-frameworks/neovim.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
index 536b57ec9655..1b28c7b2cc2a 100644
--- a/doc/languages-frameworks/neovim.section.md
+++ b/doc/languages-frameworks/neovim.section.md
@@ -53,7 +53,7 @@ neovim-qt.override {
 
 You can use the new unstable wrapper but the interface may change:
 - `autoconfigure`: certain plugins need a custom configuration to work with nix.
-For instance, `sqlite-lua` needs `g:sqlite_clib_path` to be set to work. Nixpkgs historically patched these in the plugins with several drawbacks: harder maintainance and making upstream work harder. Per convention, these mandatory bits of configuration are bookmarked in nixpkgs in `passthru.initLua`. Enabling `autoconfigure` adds automatically the snippets required for the plugins to work.
+For instance, `sqlite-lua` needs `g:sqlite_clib_path` to be set to work. Nixpkgs historically patched these in the plugins with several drawbacks: harder maintenance and making upstream work harder. Per convention, these mandatory bits of configuration are bookmarked in nixpkgs in `passthru.initLua`. Enabling `autoconfigure` automatically adds the snippets required for the plugins to work.
 - `autowrapRuntimeDeps`: append to PATH runtime dependencies of your plugins. For instance `rest.nvim` requires `curl` to work. Enabling `autowrapRuntimeDeps` adds it to the PATH visible by your neovim wrapper (but not your global PATH).
   neovim wrapper.
 - `luaRcContent`: extra lua code to add to the generated `init.lua`
