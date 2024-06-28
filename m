From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.otter-nvim: remove incorrect dependency nvim-treesitter
Date: Fri, 28 Jun 2024 15:55:35 +0000
Message-ID: <323184.patch.4530a7ca0723@nixpkgs.nixlore.dev>
In-Reply-To: <323184@nixpkgs.nixlore.dev>
References: <323184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323184/commits/4530a7ca07236f9272ca76e512af2091ebce939b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 45eba612a092..fbb76ddb838f 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1230,7 +1230,7 @@
   };
 
   otter-nvim = super.otter-nvim.overrideAttrs {
-    dependencies = with self; [ nvim-lspconfig nvim-treesitter ];
+    dependencies = [ self.nvim-lspconfig ];
   };
 
   overseer-nvim = super.overseer-nvim.overrideAttrs {
