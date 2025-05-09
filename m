From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-spectre: 0-unstable-2025-04-24 -> 0-unstable-2025-04-28
Date: Fri, 09 May 2025 07:48:57 +0000
Message-ID: <405501.patch.635b9bf2a101@nixpkgs.nixlore.dev>
In-Reply-To: <405501@nixpkgs.nixlore.dev>
References: <405501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405501/commits/635b9bf2a101ecdeb110e6329539107468879d92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/nvim-spectre/default.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-spectre/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-spectre/default.nix
index 6a01f22fe21e..450264c829eb 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/nvim-spectre/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/nvim-spectre/default.nix
@@ -7,12 +7,12 @@
   vimUtils,
 }:
 let
-  version = "0-unstable-2025-04-24";
+  version = "0-unstable-2025-04-28";
   src = fetchFromGitHub {
     owner = "nvim-pack";
     repo = "nvim-spectre";
-    rev = "4497feffb18db4bab6e698bcb695228c19421282";
-    hash = "sha256-pWSHOvV0VEouCyhrtn63k7+Lvs6reS81YJJCR3Ygnwg=";
+    rev = "197150cd3f30eeb1b3fd458339147533d91ac385";
+    hash = "sha256-ATW1QJ2aXHcUtGK6MNLSq4VkML3FLQphVcLqfzoX9PI=";
   };
 
   spectre_oxi = rustPlatform.buildRustPackage {
