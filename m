From: "Coutinho de Souza" <dev@onemoresuza.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.snipe-nvim: init at 2024-10-15
Date: Wed, 16 Oct 2024 22:28:56 +0000
Message-ID: <349153.patch.1df624184655@nixpkgs.nixlore.dev>
In-Reply-To: <349153@nixpkgs.nixlore.dev>
References: <349153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349153/commits/1df6241846552e2c6ad36f4f3b80ae3007e0a988
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 87b64f82b10f..466b22810407 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -11171,6 +11171,18 @@ final: prev:
     meta.homepage = "https://github.com/camspiers/snap/";
   };
 
+  snipe-nvim = buildVimPlugin {
+    pname = "snipe.nvim";
+    version = "2024-10-15";
+    src = fetchFromGitHub {
+      owner = "leath-dub";
+      repo = "snipe.nvim";
+      rev = "e2d43b9290480d745910b5a872a504651da29bd3";
+      sha256 = "0qp8ix27nm4j1y91p5mqzw9pg7lq8jbyhiig8j7kw0lwnyx93srh";
+    };
+    meta.homepage = "https://github.com/leath-dub/snipe.nvim/";
+  };
+
   snippets-nvim = buildVimPlugin {
     pname = "snippets.nvim";
     version = "2020-09-09";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 5a41b4afb65f..9747cc1db379 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -937,6 +937,7 @@ https://github.com/gorkunov/smartpairs.vim/,,
 https://github.com/ibhagwan/smartyank.nvim/,,
 https://github.com/folke/snacks.nvim/,HEAD,
 https://github.com/camspiers/snap/,,
+https://github.com/leath-dub/snipe.nvim/,HEAD,
 https://github.com/norcalli/snippets.nvim/,,
 https://github.com/shaunsingh/solarized.nvim/,HEAD,
 https://github.com/sainnhe/sonokai/,,
