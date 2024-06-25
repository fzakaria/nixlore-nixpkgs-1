From: "yelircaasi" <isaac.r.riley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treesitter: add xit grammar
Date: Tue, 25 Jun 2024 09:49:35 +0000
Message-ID: <322354.patch.859c6904c47a@nixpkgs.nixlore.dev>
In-Reply-To: <322354@nixpkgs.nixlore.dev>
References: <322354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322354/commits/859c6904c47a9b7bd0b1638a29ccf9268a42196d
X-GitHub-Login: yelircaasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/nvim-treesitter/generated.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index c4a0aea58999..bded43a8a45e 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -3043,6 +3043,17 @@
     };
     meta.homepage = "https://github.com/ObserverOfTime/tree-sitter-xcompose";
   };
+  xit = buildGrammar {
+    language = "xit";
+    version = "2024-03-16";
+    src = fetchFromGitHub {
+      owner = "synaptiko";
+      repo = "tree-sitter-xit";
+      rev = "a4fad351bfa5efdcb379b40c36671413fbe9caac";
+      hash = "sha256-wTr7YyGnz/dWfA5oecRqxeR8Unoob6isGnQg4/iu+MI=";
+    };
+    meta.homepage = "https://github.com/synaptiko/tree-sitter-xit";
+  };
   xml = buildGrammar {
     language = "xml";
     version = "0.0.0+rev=648183d";
