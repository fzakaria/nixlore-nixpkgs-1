From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-clap: 0.54-unstable-2024-08-11 -> 0.54
Date: Mon, 26 Aug 2024 06:47:45 +0000
Message-ID: <337407.patch.745210c8df3c@nixpkgs.nixlore.dev>
In-Reply-To: <337407@nixpkgs.nixlore.dev>
References: <337407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337407/commits/745210c8df3c8cf44d1ecb8eb3e428e265fdba62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/vim-clap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/vim-clap/default.nix b/pkgs/applications/editors/vim/plugins/vim-clap/default.nix
index 84a906b9e882..8c345edfff4e 100644
--- a/pkgs/applications/editors/vim/plugins/vim-clap/default.nix
+++ b/pkgs/applications/editors/vim/plugins/vim-clap/default.nix
@@ -11,7 +11,7 @@
 }:
 
 let
-  version = "0.54-unstable-2024-08-11";
+  version = "0.54";
 
   src = fetchFromGitHub {
     owner = "liuchengxu";
