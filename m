From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.lsp_lines-nvim: unstable-2024-12-10 -> 3.0.0
Date: Mon, 10 Feb 2025 17:24:18 +0000
Message-ID: <380946.patch.669ebb997857@nixpkgs.nixlore.dev>
In-Reply-To: <380946@nixpkgs.nixlore.dev>
References: <380946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380946/commits/669ebb997857cb45bb2c1316eccf6a5f8c8f51cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/lsp_lines-nvim/default.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/lsp_lines-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/lsp_lines-nvim/default.nix
index 34fa410f2b46..67d16f368e40 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/lsp_lines-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/lsp_lines-nvim/default.nix
@@ -6,7 +6,7 @@
 }:
 vimUtils.buildVimPlugin {
   pname = "lsp_lines.nvim";
-  version = "unstable-2024-12-10";
+  version = "3.0.0";
 
   src = fetchFromSourcehut {
     owner = "~whynothugo";
