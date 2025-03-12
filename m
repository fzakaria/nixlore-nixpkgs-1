From: =?utf-8?q?Andr=C3=A9_Oliveira?= <andre.oliveira@q-better.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.YankRing-vim: remove sourceRoot to fix build
Date: Wed, 12 Mar 2025 15:07:21 +0000
Message-ID: <389256.patch.9b533528a4b2@nixpkgs.nixlore.dev>
In-Reply-To: <389256@nixpkgs.nixlore.dev>
References: <389256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389256/commits/9b533528a4b2947ff3903c395fd50068ad265ddf
X-GitHub-Login: p32blo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 1cb5b894bca9..4e58e0ebeb71 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3861,10 +3861,6 @@ in
     dependencies = [ self.nui-nvim ];
   };
 
-  YankRing-vim = super.YankRing-vim.overrideAttrs {
-    sourceRoot = ".";
-  };
-
   yanky-nvim = super.yanky-nvim.overrideAttrs {
     nvimSkipModule = [
       # Optional telescope integration
