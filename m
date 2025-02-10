From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.rainbow-delimiters-nvim: unstable-2025-01-12 -> 0.8.0
Date: Mon, 10 Feb 2025 17:30:31 +0000
Message-ID: <380952.patch.1cff14d336b3@nixpkgs.nixlore.dev>
In-Reply-To: <380952@nixpkgs.nixlore.dev>
References: <380952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380952/commits/1cff14d336b320260eed632094cd655c56f32989
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/non-generated/rainbow-delimiters-nvim/default.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/rainbow-delimiters-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/rainbow-delimiters-nvim/default.nix
index 1e921dde3288..786060dfe3ee 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/rainbow-delimiters-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/rainbow-delimiters-nvim/default.nix
@@ -6,7 +6,7 @@
 }:
 vimUtils.buildVimPlugin {
   pname = "rainbow-delimiters.nvim";
-  version = "unstable-2025-01-12";
+  version = "0.8.0";
 
   src = fetchFromGitLab {
     owner = "HiPhish";
