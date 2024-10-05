From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.plugin-git: 0.2 -> 0.3
Date: Sat, 05 Oct 2024 22:41:43 +0000
Message-ID: <346751.patch.9f8bd64c44fa@nixpkgs.nixlore.dev>
In-Reply-To: <346751@nixpkgs.nixlore.dev>
References: <346751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346751/commits/9f8bd64c44fa9cd4e372f4653d9fd93a2897967f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jhillyerd/plugin-git/compare/refs/tags/v0.2...v0.3

Changelog: https://github.com/jhillyerd/plugin-git/releases/tag/v0.3
---
 pkgs/shells/fish/plugins/plugin-git.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/shells/fish/plugins/plugin-git.nix b/pkgs/shells/fish/plugins/plugin-git.nix
index f15a1bcb0eb7..d457df7dd498 100644
--- a/pkgs/shells/fish/plugins/plugin-git.nix
+++ b/pkgs/shells/fish/plugins/plugin-git.nix
@@ -2,20 +2,20 @@
 
 buildFishPlugin rec {
   pname = "plugin-git";
-  version = "0.2";
+  version = "0.3";
 
   src = fetchFromGitHub {
     owner = "jhillyerd";
     repo = "plugin-git";
     rev = "refs/tags/v${version}";
-    hash = "sha256-DQLRat7uGoK57g/1x9Y514gtjvDdf9j4Iqnwif8QWVU=";
+    hash = "sha256-p7vvwisu3mvVOE1DcALbzuGJqWBcE1h71UjaopGdxE0=";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Git plugin for fish (similar to oh-my-zsh git)";
     homepage = "https://github.com/jhillyerd/plugin-git";
     changelog = "https://github.com/jhillyerd/plugin-git/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ GaetanLepage unsolvedcypher ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage unsolvedcypher ];
   };
 }
