From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins.rtp-nvim: init at 1.1.0
Date: Fri, 23 Aug 2024 08:43:21 +0000
Message-ID: <336728.patch.2ac41cd4cff9@nixpkgs.nixlore.dev>
In-Reply-To: <336728@nixpkgs.nixlore.dev>
References: <336728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336728/commits/2ac41cd4cff964e820378a186c03d8b6f3af1265
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index fb98d04ee0e7..96d9e925390f 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1401,6 +1401,8 @@
     dependencies = with self; [ nvim-lspconfig ];
   };
 
+  rtp-nvim = neovimUtils.buildNeovimPlugin { luaAttr = "rtp-nvim"; };
+
   rustaceanvim = neovimUtils.buildNeovimPlugin { luaAttr = "rustaceanvim"; };
 
   sg-nvim = super.sg-nvim.overrideAttrs (old:
