From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] niri: add getchoo as maintainer
Date: Tue, 08 Oct 2024 05:40:41 +0000
Message-ID: <347232.patch.9b12b9803339@nixpkgs.nixlore.dev>
In-Reply-To: <347232@nixpkgs.nixlore.dev>
References: <347232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347232/commits/9b12b98033391f685d5ff5c225f5d69485154a77
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niri/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
index e0d0a0fa4e62..c41c04dd5dd8 100644
--- a/pkgs/by-name/ni/niri/package.nix
+++ b/pkgs/by-name/ni/niri/package.nix
@@ -118,6 +118,7 @@ rustPlatform.buildRustPackage rec {
       iogamaster
       foo-dogsquared
       sodiboo
+      getchoo
     ];
     mainProgram = "niri";
     platforms = lib.platforms.linux;
