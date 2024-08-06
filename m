From: "James Williams" <james@berserksystems.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: hash on tree-sitter-sql
Date: Tue, 06 Aug 2024 20:51:20 +0000
Message-ID: <332824.patch.12cd5bd532f4@nixpkgs.nixlore.dev>
In-Reply-To: <332824@nixpkgs.nixlore.dev>
References: <332824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332824/commits/12cd5bd532f46b1c39a70a3a3a8336f16b6be010
X-GitHub-Login: jamesreprise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/nvim-treesitter/generated.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index 4c995c70da18..a5aecfdc351f 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -2560,7 +2560,7 @@
       owner = "derekstride";
       repo = "tree-sitter-sql";
       rev = "b8175006d9c8120d41cf40a4ef3711bbbbc08973";
-      hash = "sha256-idQB8Wqw7lvU192y7+UgFvcwlmY71/mu9jJ4hRc4ud4=";
+      hash = "sha256-ZURUEd7TokBIVVejRoBiXMQ1XwUEgMnzOhQiV+Tdpk0=";
     };
     meta.homepage = "https://github.com/derekstride/tree-sitter-sql";
   };
