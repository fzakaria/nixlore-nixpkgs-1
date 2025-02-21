From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.jsonlint: add meta.mainProgram
Date: Fri, 21 Feb 2025 19:33:43 +0000
Message-ID: <384019.patch.7a3adbdb09ba@nixpkgs.nixlore.dev>
In-Reply-To: <384019@nixpkgs.nixlore.dev>
References: <384019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384019/commits/7a3adbdb09bab23894f4d4de98647f42b1eeed27
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/main-programs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
index f8da186575d7..a98fde27815c 100644
--- a/pkgs/development/node-packages/main-programs.nix
+++ b/pkgs/development/node-packages/main-programs.nix
@@ -30,6 +30,7 @@
   fleek-cli = "fleek";
   grunt-cli = "grunt";
   gulp-cli = "gulp";
+  jsonlint = "jsonlint";
   localtunnel = "lt";
   lua-fmt = "luafmt";
   parsoid = "parse.js";
