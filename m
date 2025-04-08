From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.bitbake-vim: 2.8.8 -> 2.10.4
Date: Tue, 08 Apr 2025 23:47:33 +0000
Message-ID: <397241.patch.439103b95b24@nixpkgs.nixlore.dev>
In-Reply-To: <397241@nixpkgs.nixlore.dev>
References: <397241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397241/commits/439103b95b24ca7c65e543eca7b8aa54336b7025
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/bitbake-vim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix
index 178e59579256..fc811bb0ff8a 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix
@@ -5,13 +5,13 @@
 }:
 vimUtils.buildVimPlugin rec {
   pname = "bitbake-vim";
-  version = "2.8.8";
+  version = "2.10.4";
 
   src = fetchFromGitHub {
     owner = "openembedded";
     repo = "bitbake";
     tag = version;
-    hash = "sha256-ShNMTsDL2N2BxwsHetn9rSQdWUBtF/N1EVAbYHXgBSY=";
+    hash = "sha256-gdxPnRhd4Hj1PWgCU5A/+639ndJXlkdArOBZt6eiZWA=";
   };
 
   sourceRoot = "source/contrib/vim";
