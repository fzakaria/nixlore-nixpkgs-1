From: "Ricardo Pinto" <hessian_loom_0u@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.neotree-nvim: init at 2024-05-22
Date: Wed, 22 May 2024 07:53:15 +0000
Message-ID: <313593.patch.6934083e6ab4@nixpkgs.nixlore.dev>
In-Reply-To: <313593@nixpkgs.nixlore.dev>
References: <313593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313593/commits/6934083e6ab4f171bb29b97edaeb21b20a09c455
X-GitHub-Login: rmgpinto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 5eb772dccf05..fa7162c72fc0 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -6985,6 +6985,18 @@ final: prev:
     meta.homepage = "https://github.com/lawrence-laz/neotest-zig/";
   };
 
+  neotree-nvim = buildNeovimPlugin {
+    pname = "neotree.nvim";
+    version = "2024-05-22";
+    src = fetchFromGitHub {
+      owner = "nvim-neotree";
+      repo = "neotree.nvim";
+      rev = "29f7c215332ba95e470811c380ddbce2cebe2af4";
+      sha256 = "1k3fhgpakr1b8x9fk7sq699h3479k8x9yc3jbq7xq2jk7p0n4m62";
+    };
+    meta.homepage = "https://github.com/nvim-neo-tree/neo-tree.nvim/";
+  };
+
   neovim-ayu = buildVimPlugin {
     pname = "neovim-ayu";
     version = "2024-04-05";
