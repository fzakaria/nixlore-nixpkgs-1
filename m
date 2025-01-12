From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] vimPlugins.nvim-spectre: remove explicit nvimRequireCheck
Date: Sun, 12 Jan 2025 21:09:52 +0000
Message-ID: <373283.patch.7673412bb543@nixpkgs.nixlore.dev>
In-Reply-To: <373283@nixpkgs.nixlore.dev>
References: <373283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373283/commits/7673412bb543249078717dfbf57c6edf56a36e5b
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/nvim-spectre/default.nix  | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-spectre/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-spectre/default.nix
index 4de9cbeaa0a3..5499303b5e8b 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/nvim-spectre/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/nvim-spectre/default.nix
@@ -42,8 +42,6 @@ vimUtils.buildVimPlugin {
     ln -s ${spectre_oxi}/lib/libspectre_oxi.* $out/lua/spectre_oxi.so
   '';
 
-  nvimRequireCheck = "spectre";
-
   passthru = {
     updateScript = nix-update-script {
       extraArgs = [ "--version=branch" ];
