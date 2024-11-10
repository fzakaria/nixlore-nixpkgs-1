From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] jellyfin-ffmpeg: cleanup
Date: Sun, 10 Nov 2024 07:27:59 +0000
Message-ID: <354936.patch.9e6299e26d69@nixpkgs.nixlore.dev>
In-Reply-To: <354936@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936/commits/9e6299e26d6984eadae507bfc13830ed9cf87a49
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-ffmpeg/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
index f667b9de6ab2..d4b91b57b1e7 100644
--- a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
+++ b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
@@ -1,6 +1,5 @@
 { ffmpeg
 , fetchFromGitHub
-, fetchpatch
 , lib
 }:
 
