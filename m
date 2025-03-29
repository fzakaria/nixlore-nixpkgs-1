From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.bitbake-vim: 2025-03-24 -> 2024-04.8-scarthgap
Date: Sat, 29 Mar 2025 00:46:55 +0000
Message-ID: <394152.patch.40b1f86365d0@nixpkgs.nixlore.dev>
In-Reply-To: <394152@nixpkgs.nixlore.dev>
References: <394152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394152/commits/40b1f86365d01b0fc9c4e1045d01667a6be42f19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/bitbake-vim/default.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix
index f9691b378df8..c603a4e0b92d 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix
@@ -5,7 +5,7 @@
 }:
 vimUtils.buildVimPlugin {
   pname = "bitbake-vim";
-  version = "2025-03-24";
+  version = "2024-04.8-scarthgap";
 
   src = fetchFromGitHub {
     owner = "openembedded";
