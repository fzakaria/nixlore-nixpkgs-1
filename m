From: "FlyingStitchman" <stitchy@stitchy.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.spaceman-nvim: init at 2024-11-03
Date: Mon, 25 Nov 2024 04:28:34 +0000
Message-ID: <358884.patch.a0ffe5aefaac@nixpkgs.nixlore.dev>
In-Reply-To: <358884@nixpkgs.nixlore.dev>
References: <358884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358884/commits/a0ffe5aefaac2284671cc4dad20f05d62e93bdc0
X-GitHub-Login: FlyingStitchman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index ebaa40f67ca4..6cb8b91f7766 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -11447,6 +11447,18 @@ final: prev:
     meta.homepage = "https://github.com/liuchengxu/space-vim/";
   };
 
+  spaceman-nvim = buildVimPlugin {
+    pname = "spaceman.nvim";
+    version = "2024-11-03";
+    src = fetchFromGitHub {
+      owner = "FireIsGood";
+      repo = "spaceman.nvim";
+      rev = "7910d202073bcc5f567481426f771b3737451dd9";
+      sha256 = "1p2j6yygqsmxbvxns4ssiyspsnpbz12pq29s9vs3n5x2ddxrrwjn";
+    };
+    meta.homepage = "https://github.com/FireIsGood/spaceman.nvim/";
+  };
+
   spacevim = buildVimPlugin {
     pname = "spacevim";
     version = "2018-03-29";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 78861f290f02..62adb2526da1 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -951,6 +951,7 @@ https://github.com/sainnhe/sonokai/,,
 https://github.com/sQVe/sort.nvim/,HEAD,
 https://github.com/chikatoike/sourcemap.vim/,,
 https://github.com/liuchengxu/space-vim/,,
+https://github.com/FireIsGood/spaceman.nvim/,HEAD,
 https://github.com/ctjhoa/spacevim/,,
 https://github.com/chrisgeo/sparkup/,,
 https://github.com/cxwx/specs.nvim/,HEAD,
