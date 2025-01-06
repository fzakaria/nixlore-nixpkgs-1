From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nray: remove obsolete `TARGET_OS_*` workaround
Date: Mon, 06 Jan 2025 15:41:54 +0000
Message-ID: <371476.patch.db53f14a1163@nixpkgs.nixlore.dev>
In-Reply-To: <371476@nixpkgs.nixlore.dev>
References: <371476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371476/commits/db53f14a1163551d0137a3acc74cbd52151f0761
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nr/nray/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/nr/nray/package.nix b/pkgs/by-name/nr/nray/package.nix
index 8e5716ef6c2f..475ac85dba52 100644
--- a/pkgs/by-name/nr/nray/package.nix
+++ b/pkgs/by-name/nr/nray/package.nix
@@ -22,10 +22,6 @@ buildGoModule rec {
     "-w"
   ];
 
-  env = {
-    CGO_CFLAGS = "-Wno-undef-prefix";
-  };
-
   meta = with lib; {
     description = "Distributed port scanner";
     homepage = "https://github.com/nray-scanner/nray";
