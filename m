From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-treesitter-parsers.norg: remove
Date: Sun, 18 May 2025 18:36:03 +0000
Message-ID: <408464.patch.f5d96b973ce0@nixpkgs.nixlore.dev>
In-Reply-To: <408464@nixpkgs.nixlore.dev>
References: <408464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408464/commits/f5d96b973ce05b05810f7f7aad1a3f9087457f8e
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed by running the update script again

https://github.com/nvim-treesitter/nvim-treesitter/issues/7866
---
 .../editors/vim/plugins/nvim-treesitter/generated.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index 623071fd5ab9..6cd3aca03402 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -1967,17 +1967,6 @@
     };
     meta.homepage = "https://github.com/cstrahan/tree-sitter-nix";
   };
-  norg = buildGrammar {
-    language = "norg";
-    version = "0.0.0+rev=d89d95a";
-    src = fetchFromGitHub {
-      owner = "nvim-neorg";
-      repo = "tree-sitter-norg";
-      rev = "d89d95af13d409f30a6c7676387bde311ec4a2c8";
-      hash = "sha256-z3h5qMuNKnpQgV62xZ02F5vWEq4VEnm5lxwEnIFu+Rw=";
-    };
-    meta.homepage = "https://github.com/nvim-neorg/tree-sitter-norg";
-  };
   nqc = buildGrammar {
     language = "nqc";
     version = "0.0.0+rev=14e6da1";
