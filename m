From: "Vishal Das" <26341736+dvishal485@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfprint-focaltech-2808-a658: set as broken
Date: Tue, 10 Jun 2025 15:18:27 +0000
Message-ID: <415608.patch.1e081f20d417@nixpkgs.nixlore.dev>
In-Reply-To: <415608@nixpkgs.nixlore.dev>
References: <415608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415608/commits/1e081f20d41763d975bd7c313ec20c609f242b30
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d90352375264ae04da1517de582b2f45ad54e41)
---
 pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix b/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix
index 41b7b3129ce3..f112bc9e5b90 100644
--- a/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix
+++ b/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix
@@ -100,5 +100,6 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.imsick ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    broken = true; # needs older version of fprintd (v1.94.4)
   };
 }
