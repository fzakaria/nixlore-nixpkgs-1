From: "Diego" <diego@strebel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goimapnotify: 2.5.2 -> 2.5.3
Date: Tue, 15 Jul 2025 15:27:11 +0000
Message-ID: <425472.patch.5fa7b0683dee@nixpkgs.nixlore.dev>
In-Reply-To: <425472@nixpkgs.nixlore.dev>
References: <425472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425472/commits/5fa7b0683dee398baa3740c324be2d74410853d8
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goimapnotify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goimapnotify/package.nix b/pkgs/by-name/go/goimapnotify/package.nix
index 1091247f6ea5..a31b424e539c 100644
--- a/pkgs/by-name/go/goimapnotify/package.nix
+++ b/pkgs/by-name/go/goimapnotify/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "goimapnotify";
-  version = "2.5.2";
+  version = "2.5.3";
 
   src = fetchFromGitLab {
     owner = "shackra";
     repo = "goimapnotify";
     tag = version;
-    hash = "sha256-ZCcnAwkfU1EoCtbQiR76f8drcYqgxxsz2eJJr5mbr6A=";
+    hash = "sha256-sA2fXk7/xnPl8ogrF00fiRCZvhFoHWjNlugL6gTGHk0=";
   };
 
   vendorHash = "sha256-5cZzaCoOR1R7iST0q3GaJbYIbKKEigeWqhp87maOL04=";
