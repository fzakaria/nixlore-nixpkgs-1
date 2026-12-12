From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.codediff-nvim: 4.0.8 -> 4.2.2
Date: Sat, 12 Dec 2026 13:52:23 +0000
Message-ID: <601361.patch.7143d88c46be@nixpkgs.nixlore.dev>
In-Reply-To: <601361@nixpkgs.nixlore.dev>
References: <601361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601361/commits/7143d88c46bee96b829e6e6489957a6fa8530e08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/codediff-nvim/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix
index 7791edeb36a0..fa86a4f00200 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix
@@ -12,13 +12,13 @@
 }:
 vimUtils.buildVimPlugin rec {
   pname = "codediff.nvim";
-  version = "4.0.8";
+  version = "4.2.2";
 
   src = fetchFromGitHub {
     owner = "esmuellert";
     repo = "codediff.nvim";
     tag = "v${version}";
-    hash = "sha256-hzeMFNrptA3MO1htsQtcASla9zaoC8r2KKpwQvCuRMw=";
+    hash = "sha256-bJHlW5uGUfaopIaKSebqYiAS6w+ia+dJbxfeP35dXkc=";
   };
 
   dependencies = [ vimPlugins.nui-nvim ];
