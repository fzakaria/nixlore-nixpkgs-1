From: "mmfallacy" <31348500+mmfallacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.mini-snippets: init at 2025-01-11
Date: Sat, 11 Jan 2025 20:56:13 +0000
Message-ID: <373032.patch.555e3e86ce39@nixpkgs.nixlore.dev>
In-Reply-To: <373032@nixpkgs.nixlore.dev>
References: <373032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373032/commits/555e3e86ce39dc4916935927dde83bd7127ff7eb
X-GitHub-Login: mmfallacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index c9daddca783c..56c2799a4763 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -7167,6 +7167,18 @@ final: prev:
     meta.homepage = "https://github.com/echasnovski/mini.sessions/";
   };
 
+  mini-snippets = buildVimPlugin {
+    pname = "mini.snippets";
+    version = "2025-01-11";
+    src = fetchFromGitHub {
+      owner = "echasnovski";
+      repo = "mini.snippets";
+      rev = "72920f62e3dd1330720e94e8f5d42592f3a1ecf8";
+      sha256 = "0lyyv95zzwa6kn3gz7sah6v7jqj635c45n88my2sx8wknadkv30y";
+    };
+    meta.homepage = "https://github.com/echasnovski/mini.snippets/";
+  };
+
   mini-splitjoin = buildVimPlugin {
     pname = "mini.splitjoin";
     version = "2024-07-01";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 9b96843f924e..5290574296de 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -594,6 +594,7 @@ https://github.com/echasnovski/mini.operators/,HEAD,
 https://github.com/echasnovski/mini.pairs/,HEAD,
 https://github.com/echasnovski/mini.pick/,HEAD,
 https://github.com/echasnovski/mini.sessions/,HEAD,
+https://github.com/echasnovski/mini.snippets/,HEAD,
 https://github.com/echasnovski/mini.splitjoin/,HEAD,
 https://github.com/echasnovski/mini.starter/,HEAD,
 https://github.com/echasnovski/mini.statusline/,HEAD,
