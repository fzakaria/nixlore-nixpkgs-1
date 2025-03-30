From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.pckr-nvim: init at 2025-03-30
Date: Sun, 30 Mar 2025 10:39:02 +0000
Message-ID: <394571.patch.ba2f239cae36@nixpkgs.nixlore.dev>
In-Reply-To: <394571@nixpkgs.nixlore.dev>
References: <394571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394571/commits/ba2f239cae36e5252ed29004cd77e2d4ea8f49ae
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 60c501232089..d52a00a63902 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -11697,6 +11697,19 @@ final: prev:
     meta.hydraPlatforms = [ ];
   };
 
+  pckr-nvim = buildVimPlugin {
+    pname = "pckr.nvim";
+    version = "2025-03-30";
+    src = fetchFromGitHub {
+      owner = "lewis6991";
+      repo = "pckr.nvim";
+      rev = "d299abb91f2cf1aa0e4733dfd76ed2f98b915e55";
+      sha256 = "17n71x66vpixialjpx8hayknn3f6h2crbcpmn3chxfczsjvqkhhz";
+    };
+    meta.homepage = "https://github.com/lewis6991/pckr.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   pear-tree = buildVimPlugin {
     pname = "pear-tree";
     version = "2024-11-29";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index c8dd0ca5c63b..8f7c8c79fdab 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -897,6 +897,7 @@ https://github.com/roobert/palette.nvim/,HEAD,
 https://github.com/NLKNguyen/papercolor-theme/,,
 https://github.com/pappasam/papercolor-theme-slim/,HEAD,
 https://github.com/dundalek/parpar.nvim/,,
+https://github.com/lewis6991/pckr.nvim/,HEAD,
 https://github.com/tmsvg/pear-tree/,,
 https://github.com/steelsojka/pears.nvim/,,
 https://github.com/olimorris/persisted.nvim/,HEAD,
