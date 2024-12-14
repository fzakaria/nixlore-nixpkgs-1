From: "nigelhaney" <nigel.haney27@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.roslyn-nvim: remove lspconfig from dependencies
Date: Sat, 14 Dec 2024 02:22:41 +0000
Message-ID: <365083.patch.cffcb2560be8@nixpkgs.nixlore.dev>
In-Reply-To: <365083@nixpkgs.nixlore.dev>
References: <365083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365083/commits/cffcb2560be84d27c16f529311600d0f41455340
X-GitHub-Login: nhaney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 465d3dd7b588..8a7b99cbe68f 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2738,7 +2738,6 @@ in
   };
 
   roslyn-nvim = super.roslyn-nvim.overrideAttrs {
-    dependencies = [ self.nvim-lspconfig ];
     nvimRequireCheck = "roslyn";
   };
 
