From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.rainbow-delimiters-nvim: unstable-2025-01-12 -> 0.9.1
Date: Tue, 01 Apr 2025 10:19:23 +0000
Message-ID: <395135.patch.76b48f26f076@nixpkgs.nixlore.dev>
In-Reply-To: <395135@nixpkgs.nixlore.dev>
References: <395135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395135/commits/76b48f26f0768eefb60b29ee1b6269dafd9fd37e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../non-generated/rainbow-delimiters-nvim/default.nix     | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/rainbow-delimiters-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/rainbow-delimiters-nvim/default.nix
index 063e49cf40ec..7664e921c96f 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/rainbow-delimiters-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/rainbow-delimiters-nvim/default.nix
@@ -4,15 +4,15 @@
   fetchFromGitLab,
   nix-update-script,
 }:
-vimUtils.buildVimPlugin {
+vimUtils.buildVimPlugin rec {
   pname = "rainbow-delimiters.nvim";
-  version = "unstable-2025-01-12";
+  version = "0.9.1";
 
   src = fetchFromGitLab {
     owner = "HiPhish";
     repo = "rainbow-delimiters.nvim";
-    rev = "85b80abaa09cbbc039e3095b2f515b3cf8cadd11";
-    hash = "sha256-zWHXYs3XdnoszqOFY3hA2L5mNn1a44OAeKv3lL3EMEw=";
+    tag = "v${version}";
+    hash = "sha256-FGM9QWpveaICACDEVc6jpJNAfJ93gFxz0VHxCrzDaYs=";
   };
 
   nvimSkipModules = [
