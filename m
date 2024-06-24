From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.rocks-config-nvim: init at 1.5.0
Date: Mon, 24 Jun 2024 12:16:59 +0000
Message-ID: <322161.patch.80fbede31de8@nixpkgs.nixlore.dev>
In-Reply-To: <322161@nixpkgs.nixlore.dev>
References: <322161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322161/commits/80fbede31de82c4b2d5e3a880e4aab74265c93d1
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 39c1b40e776a..1eb32501131a 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1289,6 +1289,8 @@
 
   rocks-nvim = neovimUtils.buildNeovimPlugin { luaAttr = "rocks-nvim"; };
 
+  rocks-config-nvim = neovimUtils.buildNeovimPlugin { luaAttr = "rocks-config-nvim"; };
+
   roslyn-nvim = super.roslyn-nvim.overrideAttrs {
     dependencies = with self; [ nvim-lspconfig ];
   };
