From: "lain ping tool" <35755164+l1npengtul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] Update pkgs/by-name/ai/airwin2rack/package.nix
Date: Tue, 07 Jan 2025 11:34:31 +0000
Message-ID: <371759.patch.430c4390e098@nixpkgs.nixlore.dev>
In-Reply-To: <371759@nixpkgs.nixlore.dev>
References: <371759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371759/commits/430c4390e09827efb4c46c7973ccd51f5e262c68
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nicoo <nicoo@mur.at>
---
 pkgs/by-name/ai/airwin2rack/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
index 24d6b84d9eda..e706199633df 100644
--- a/pkgs/by-name/ai/airwin2rack/package.nix
+++ b/pkgs/by-name/ai/airwin2rack/package.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   fetchFromGitHub,
-  pkgs,
   lib,
   makeDesktopItem,
   copyDesktopItems,
