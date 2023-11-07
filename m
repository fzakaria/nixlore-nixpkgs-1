From: "suvash" <suvash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vimPlugins: resolve github repository redirects
Date: Tue, 07 Nov 2023 17:22:41 +0000
Message-ID: <266100.patch.5f0ff2bbc899@nixpkgs.nixlore.dev>
In-Reply-To: <266100@nixpkgs.nixlore.dev>
References: <266100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266100/commits/5f0ff2bbc8997f07e56a84a5534bd2699a3ead84
X-GitHub-Login: suvash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 117e5b81fd00..46b389ab8059 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5628,12 +5628,12 @@ final: prev:
 
   molten-nvim = buildVimPlugin {
     pname = "molten-nvim";
-    version = "2023-11-09";
+    version = "2023-11-10";
     src = fetchFromGitHub {
       owner = "benlubas";
       repo = "molten-nvim";
-      rev = "6ff5954ace3a284d3d869cd70ed0d9faf05e6f63";
-      sha256 = "076xl65099k9gfcv4pmx5xlh5sfylfzfjmsdhvsjnymkk9iy3s85";
+      rev = "29763c6d49eaa8d0c9c9093a88fb38db34ba4875";
+      sha256 = "1hxr0grv8fcaik3kbcd323jz5zgqc0k353n7lrrs0ka2qicz94k5";
     };
     meta.homepage = "https://github.com/benlubas/molten-nvim/";
   };
