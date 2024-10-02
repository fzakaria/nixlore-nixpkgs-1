From: "Rintaro Okamura" <rintaro.okamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] vimPlugins.nvim-dap-rego: update 2024-09-15 -> 2024-09-28
Date: Wed, 02 Oct 2024 14:49:43 +0000
Message-ID: <345945.patch.58675fa627e2@nixpkgs.nixlore.dev>
In-Reply-To: <345945@nixpkgs.nixlore.dev>
References: <345945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345945/commits/58675fa627e2b0cec37e16f91e788b9dfc305199
X-GitHub-Login: jmatsushita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Rintaro Okamura <rintaro.okamura@gmail.com>
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index be89c5466720..91e789d3375a 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -8492,12 +8492,12 @@ final: prev:
 
   nvim-dap-rego = buildVimPlugin {
     pname = "nvim-dap-rego";
-    version = "2024-09-15";
+    version = "2024-09-28";
     src = fetchFromGitHub {
       owner = "rinx";
       repo = "nvim-dap-rego";
-      rev = "1fa446e7e482d193a8c0cf089a3bc422d71cb47a";
-      sha256 = "14ml164dca4ks1hm6d7hd6wsafr5kp17y0n46mphvvhqfrgs09cg";
+      rev = "ab13103327b5e336a0d059ec2d9f1022c26ffadf";
+      sha256 = "05ainkya2z6hm02glz2xcnd39y3fvkdmsgnl6la7kchin227l6w4";
     };
     meta.homepage = "https://github.com/rinx/nvim-dap-rego/";
   };
