From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xiasl: Remove unused imagemagik argument
Date: Sat, 06 Apr 2024 13:21:23 +0000
Message-ID: <302104.patch.5e0952e26454@nixpkgs.nixlore.dev>
In-Reply-To: <302104@nixpkgs.nixlore.dev>
References: <302104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302104/commits/5e0952e26454baa8e4e20b79b69d19a6e03e05af
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/xi/xiasl/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/xi/xiasl/package.nix b/pkgs/by-name/xi/xiasl/package.nix
index a34f23356b5f..4433e609143a 100644
--- a/pkgs/by-name/xi/xiasl/package.nix
+++ b/pkgs/by-name/xi/xiasl/package.nix
@@ -4,7 +4,6 @@
 , makeDesktopItem
 , copyDesktopItems
 , libsForQt5
-, imagemagick
 , acpica-tools
 }:
 
