From: "linsui" <linsui@inbox.lv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.lazydev-nvim: fix pname
Date: Tue, 18 Jun 2024 10:23:19 +0000
Message-ID: <320746.patch.aea6732c88ac@nixpkgs.nixlore.dev>
In-Reply-To: <320746@nixpkgs.nixlore.dev>
References: <320746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320746/commits/aea6732c88ac848ba54db5a0ebe7aa77df4da798
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 7507faa4e81e..beae17b2be00 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5328,7 +5328,7 @@ final: prev:
   };
 
   lazydev-nvim = buildVimPlugin {
-    pname = "lazydev-nvim";
+    pname = "lazydev.nvim";
     version = "2024-06-09";
     src = fetchFromGitHub {
       owner = "folke";
