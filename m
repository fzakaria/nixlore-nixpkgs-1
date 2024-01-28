From: "D3vil0p3r" <crazysnob@live.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gruvbox-gtk-theme: fix wrong commit version date
Date: Sun, 28 Jan 2024 16:26:10 +0000
Message-ID: <284564.patch.6434454c8521@nixpkgs.nixlore.dev>
In-Reply-To: <284564@nixpkgs.nixlore.dev>
References: <284564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284564/commits/6434454c8521479b3eaed38572e6707ac00b8caa
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous `version` value related to the specified commit was wrong.

(cherry picked from commit 855f31939a04715e6bb44caee3583cf78d135d53)
---
 pkgs/data/themes/gruvbox-gtk-theme/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/themes/gruvbox-gtk-theme/default.nix b/pkgs/data/themes/gruvbox-gtk-theme/default.nix
index b579f71d8b8b..042f23bebba3 100644
--- a/pkgs/data/themes/gruvbox-gtk-theme/default.nix
+++ b/pkgs/data/themes/gruvbox-gtk-theme/default.nix
@@ -6,7 +6,7 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "gruvbox-gtk-theme";
-  version = "unstable-2023-05-26";
+  version = "unstable-2023-05-28";
 
   src = fetchFromGitHub {
     owner = "Fausto-Korpsvart";
