From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.smear-cursor-nvim: init at 2024-12-30
Date: Fri, 03 Jan 2025 21:37:52 +0000
Message-ID: <370725.patch.3e8917672f4f@nixpkgs.nixlore.dev>
In-Reply-To: <370725@nixpkgs.nixlore.dev>
References: <370725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370725/commits/3e8917672f4fda426e2741611da353377cfd058d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix    | 6 +++---
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 1 +
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 5ffbeb90305a..70db5c5e1b46 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -11485,12 +11485,12 @@ final: prev:
 
   smear-cursor-nvim = buildVimPlugin {
     pname = "smear-cursor.nvim";
-    version = "2024-12-26";
+    version = "2024-12-30";
     src = fetchFromGitHub {
       owner = "sphamba";
       repo = "smear-cursor.nvim";
-      rev = "e6de22fc4efbf7b2703317115e9c288d00e02f60";
-      sha256 = "05j8yb7whr6fa8lsar9nc6bc0gkzqr6829ypa1xb5y7wk7wlc160";
+      rev = "051fe67e0081da273e07cd33ab8357d6b720f08f";
+      sha256 = "02rr3p0lmv6jqjk3q3csfdsgxpq5lfn1889x8m71qsffpbbczxnc";
     };
     meta.homepage = "https://github.com/sphamba/smear-cursor.nvim/";
   };
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 26579292c051..9ae02d99983f 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -954,6 +954,7 @@ https://github.com/m4xshen/smartcolumn.nvim/,,
 https://github.com/gorkunov/smartpairs.vim/,,
 https://github.com/ibhagwan/smartyank.nvim/,,
 https://github.com/sphamba/smear-cursor.nvim/,HEAD,
+https://github.com/sphamba/smear-cursor.nvim/,HEAD,
 https://github.com/folke/snacks.nvim/,HEAD,
 https://github.com/camspiers/snap/,,
 https://github.com/leath-dub/snipe.nvim/,HEAD,
