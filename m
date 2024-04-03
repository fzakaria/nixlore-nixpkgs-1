From: "Daniel" <daniel@daniellaing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.cmp_yanky: Added homepage
Date: Wed, 03 Apr 2024 12:52:39 +0000
Message-ID: <301231.patch.2334a2aa5310@nixpkgs.nixlore.dev>
In-Reply-To: <301231@nixpkgs.nixlore.dev>
References: <301231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301231/commits/2334a2aa5310beb824642060fc2f7773f646fdec
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index f1a553cd6b06..34b69e51beca 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -2102,6 +2102,7 @@ final: prev:
       rev = "c3d089186ccead26eba01023502f3eeadd7a92d2";
       sha256 = "sha256-jWNoKzY0x5GPFP7JsQi4nqgg1YFJV4DqxwJRqsg6KaQ=";
     };
+    meta.homepage = "https://github.com/chrisgrieser/cmp_yanky";
   };
 
   cobalt2-nvim = buildVimPlugin {
