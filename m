From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hubstaff: 1.6.28-fafb0aba -> 1.6.29-7f771670
Date: Mon, 09 Dec 2024 21:02:50 +0000
Message-ID: <363720.patch.f67cd331d197@nixpkgs.nixlore.dev>
In-Reply-To: <363720@nixpkgs.nixlore.dev>
References: <363720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363720/commits/f67cd331d197c0175c71cb40271514829fa3ee7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hubstaff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index eaf3183e2fe5..71a81a35ad07 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -4,9 +4,9 @@
 , curl, writeShellScript, common-updater-scripts, xmlstarlet }:
 
 let
-  url = "https://app.hubstaff.com/download/8495-standard-linux-1-6-28-release/sh";
-  version = "1.6.28-fafb0aba";
-  sha256 = "sha256:1y757477hhyflk3da11fvmyyglwlp6hrii1qn3ycb0l81xyxg9s0";
+  url = "https://app.hubstaff.com/download/8792-standard-linux-1-6-29-release/sh";
+  version = "1.6.29-7f771670";
+  sha256 = "sha256:09vdpsmaj26bmnbsyxp76g3677lzi8p86gz66qbdvxly6a4x1hq9";
 
   rpath = lib.makeLibraryPath
     [ libX11 zlib libSM libICE libXext freetype libXrender fontconfig libXft
