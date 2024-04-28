From: "Sergio Ribera" <56278796+SergioRibera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.cmp-dotenv: init at 2024-04-23
Date: Sun, 28 Apr 2024 01:10:10 +0000
Message-ID: <307352.patch.93dd63c26f33@nixpkgs.nixlore.dev>
In-Reply-To: <307352@nixpkgs.nixlore.dev>
References: <307352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307352/commits/93dd63c26f33fe2b472bd0d9e4de1c65625a0136
X-GitHub-Login: SergioRibera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 5eb772dccf05..5044c689b879 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1709,6 +1709,18 @@ final: prev:
     meta.homepage = "https://github.com/dmitmel/cmp-digraphs/";
   };
 
+  cmp-dotenv = buildVimPlugin {
+    pname = "cmp-dotenv.nvim";
+    version = "2024-04-23";
+    src = fetchFromGitHub {
+      owner = "SergioRibera";
+      repo = "cmp-dotenv";
+      rev = "7af67e7ed4fd9e5b20127a624d22452fbd505ccd";
+      sha256 = "1k3dq7sf0nqmwy9fljdqikaiphy30g1ypzg5py9g8b3n9ww2b97x";
+    };
+    meta.homepage = "https://github.com/SergioRibera/cmp-dotenv";
+  };
+
   cmp-emoji = buildVimPlugin {
     pname = "cmp-emoji";
     version = "2024-03-19";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 62d8b5a519dd..6f3262008c6a 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -142,6 +142,7 @@ https://github.com/hrsh7th/cmp-copilot/,HEAD,
 https://github.com/rcarriga/cmp-dap/,HEAD,
 https://github.com/uga-rosa/cmp-dictionary/,HEAD,
 https://github.com/dmitmel/cmp-digraphs/,HEAD,
+https://github.com/SergioRibera/cmp-dotenv/,HEAD,
 https://github.com/hrsh7th/cmp-emoji/,,
 https://github.com/mtoohey31/cmp-fish/,HEAD,
 https://github.com/tzachar/cmp-fuzzy-buffer/,HEAD,
