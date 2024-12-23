From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.blink-cmp: fix pname
Date: Mon, 23 Dec 2024 17:54:24 +0000
Message-ID: <367715.patch.cdf951d628e7@nixpkgs.nixlore.dev>
In-Reply-To: <367715@nixpkgs.nixlore.dev>
References: <367715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367715/commits/cdf951d628e7a3967f53f62abf03d2e4f5660bed
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/blink-cmp/default.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix
index b3b3759f2513..5a3416ab142f 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix
@@ -29,7 +29,7 @@ let
   };
 in
 vimUtils.buildVimPlugin {
-  pname = "blink-cmp";
+  pname = "blink.cmp";
   inherit version src;
   preInstall = ''
     mkdir -p target/release
