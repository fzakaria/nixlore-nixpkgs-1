From: "Sebaguardian" <sebaguardian13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.jule-nvim: init at 2025-02-22
Date: Tue, 01 Apr 2025 17:14:44 +0000
Message-ID: <395235.patch.337986651819@nixpkgs.nixlore.dev>
In-Reply-To: <395235@nixpkgs.nixlore.dev>
References: <395235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395235/commits/33798665181975ec679ef5a7dc905a9a96424038
X-GitHub-Login: Sebaguardian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 5e37857ce43a..62a95db34463 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -6427,6 +6427,19 @@ final: prev:
     meta.hydraPlatforms = [ ];
   };
 
+  jule-nvim = buildVimPlugin {
+    pname = "jule.nvim";
+    version = "2025-02-22";
+    src = fetchFromGitHub {
+      owner = "julelang";
+      repo = "jule.nvim";
+      rev = "11c983f900dc84dca4ae6bcb54a937a1ceba4038";
+      sha256 = "0gajpcg7g3885696aljq7zky8cd0bfsjr7n2fad3d2yf0i999fif";
+    };
+    meta.homepage = "https://github.com/julelang/jule.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   julia-vim = buildVimPlugin {
     pname = "julia-vim";
     version = "2024-05-25";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index ccf8e647afcc..7cd6d172be6a 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -493,6 +493,7 @@ https://github.com/vito-c/jq.vim/,,
 https://github.com/neoclide/jsonc.vim/,,
 https://github.com/Myzel394/jsonfly.nvim/,HEAD,
 https://github.com/julelang/jule.nvim/,HEAD,
+https://github.com/julelang/jule.nvim/,HEAD,
 https://github.com/JuliaEditorSupport/julia-vim/,,
 https://github.com/GCBallesteros/jupytext.nvim/,HEAD,
 https://github.com/rebelot/kanagawa.nvim/,,
