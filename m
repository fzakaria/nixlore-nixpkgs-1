From: "Peter Trotman" <petertrotman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] added entry to generated.nix
Date: Thu, 14 Mar 2024 14:49:23 +0000
Message-ID: <295901.patch.4183f15f360e@nixpkgs.nixlore.dev>
In-Reply-To: <295901@nixpkgs.nixlore.dev>
References: <295901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295901/commits/4183f15f360edc03955efee781a7f785fbbec7b7
X-GitHub-Login: petertrotman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 75f34b1d32a9..ab1a1c39fd33 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -10133,6 +10133,18 @@ final: prev:
     meta.homepage = "https://github.com/vim-scripts/taglist.vim/";
   };
 
+  tailwindcss-colorizer-cmp-nvim = buildVimPlugin {
+    pname = "tailwindcss-colorizer-cmp.nvim";
+    version = "2023-09-09";
+    src = fetchFromGitHub {
+      owner = "roobert";
+      repo = "tailwindcss-colorizer-cmp.nvim";
+      rev = "bc25c56083939f274edcfe395c6ff7de23b67c50";
+      sha256 = "";
+    };
+    meta.homepage = "https://github.com/roobert/tailwindcss-colorizer-cmp.nvim/";
+  };
+
   tailwindcss-colors-nvim = buildVimPlugin {
     pname = "tailwindcss-colors.nvim";
     version = "2021-12-24";
