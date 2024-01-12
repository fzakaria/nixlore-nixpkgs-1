From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlr-protocols: remove unused patch
Date: Fri, 12 Jan 2024 15:51:36 +0000
Message-ID: <280529.patch.b33607d2df62@nixpkgs.nixlore.dev>
In-Reply-To: <280529@nixpkgs.nixlore.dev>
References: <280529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280529/commits/b33607d2df6238b1f74278ada8dee8e78c322517
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has fixed in https://gitlab.freedesktop.org/wlroots/wlr-protocols/-/merge_requests/110

(cherry picked from commit 88999b0f939c9463b40990b99af9036a1d66e989)
---
 pkgs/development/libraries/wlroots/protocols.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/wlroots/protocols.nix b/pkgs/development/libraries/wlroots/protocols.nix
index 87234d208da3..0a747c1e86a4 100644
--- a/pkgs/development/libraries/wlroots/protocols.nix
+++ b/pkgs/development/libraries/wlroots/protocols.nix
@@ -19,9 +19,6 @@ stdenv.mkDerivation rec {
     substituteInPlace wlr-protocols.pc.in \
       --replace '=''${pc_sysrootdir}' "=" \
       --replace '=@prefix@' "=$out"
-
-    substituteInPlace Makefile \
-      --replace 'wlr-output-power-management-v1.xml' 'wlr-output-power-management-unstable-v1.xml'
   '';
 
   doCheck = true;
