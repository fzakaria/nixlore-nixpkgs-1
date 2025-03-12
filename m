From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.neotest-mocha: plugin updater changes
Date: Wed, 12 Mar 2025 17:32:53 +0000
Message-ID: <389290.patch.ae56074717c9@nixpkgs.nixlore.dev>
In-Reply-To: <389290@nixpkgs.nixlore.dev>
References: <389290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389290/commits/ae56074717c9cc4d628cb1d418837847a9027671
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sort and append url.
---
 pkgs/applications/editors/vim/plugins/generated.nix    | 2 +-
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index b26b9494c902..0b37aac8a3c8 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -8988,7 +8988,7 @@ final: prev:
       rev = "8239023d299a692784176f202f6a4a5e0a698ad2";
       sha256 = "sha256-Fbe7xuu5Qy6GXKsvQbVcE5oG7dgKjghuX470V7sjmqA=";
     };
-    meta.homepage = "https://github.com/adrigzr/neotest-mocha";
+    meta.homepage = "https://github.com/adrigzr/neotest-mocha/";
     meta.hydraPlatforms = [ ];
   };
 
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 5addb6efd581..8c9f26d974eb 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -687,8 +687,8 @@ https://github.com/alfaix/neotest-gtest/,HEAD,
 https://github.com/MrcJkb/neotest-haskell/,HEAD,
 https://github.com/rcasia/neotest-java/,HEAD,
 https://github.com/nvim-neotest/neotest-jest/,HEAD,
-https://github.com/adrigzr/neotest-mocha/,HEAD,
 https://github.com/zidhuss/neotest-minitest/,HEAD,
+https://github.com/adrigzr/neotest-mocha/,HEAD,
 https://github.com/theutz/neotest-pest/,HEAD,
 https://github.com/olimorris/neotest-phpunit/,HEAD,
 https://github.com/thenbe/neotest-playwright/,HEAD,
