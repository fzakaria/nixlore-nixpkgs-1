From: "Tochi4h4" <74688871+Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] ophcrack: init at 3.8.0
Date: Thu, 15 Feb 2024 07:29:31 +0000
Message-ID: <288975.patch.cc6028536103@nixpkgs.nixlore.dev>
In-Reply-To: <288975@nixpkgs.nixlore.dev>
References: <288975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288975/commits/cc60285361031e3f3d5b81a698f5131ce6e812e4
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/ophcrack/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
index cd313a9af638..50bd1adb5533 100644
--- a/pkgs/by-name/op/ophcrack/package.nix
+++ b/pkgs/by-name/op/ophcrack/package.nix
@@ -13,7 +13,6 @@
 , pkg-config
 , expat
 , qtcharts
-, qtbase
 , wrapQtAppsHook
 , cmake
 }:
