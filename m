From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] waybar-mpris: unstable-2022-01-27 -> 0.1.0-unstable-2022-01-27
Date: Tue, 22 Oct 2024 14:47:05 +0000
Message-ID: <350499.patch.447e1d0bf7fd@nixpkgs.nixlore.dev>
In-Reply-To: <350499@nixpkgs.nixlore.dev>
References: <350499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350499/commits/447e1d0bf7fd9c8fe51eba5ff6e260555b1ac109
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing naming to latest standards with unstable versioning.
---
 pkgs/by-name/wa/waybar-mpris/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waybar-mpris/package.nix b/pkgs/by-name/wa/waybar-mpris/package.nix
index a628c11dfe86..93f957db33dd 100644
--- a/pkgs/by-name/wa/waybar-mpris/package.nix
+++ b/pkgs/by-name/wa/waybar-mpris/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule {
   pname = "waybar-mpris";
-  version = "unstable-2022-01-27";
+  version = "0.1.0-unstable-2022-01-27";
 
   src = fetchgit {
     url = "https://git.hrfee.pw/hrfee/waybar-mpris";
