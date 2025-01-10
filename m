From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-darwin-bundle: fix comment to use `desktopToDarwinBundle`
Date: Fri, 10 Jan 2025 02:29:06 +0000
Message-ID: <372538.patch.3b4123fdf237@nixpkgs.nixlore.dev>
In-Reply-To: <372538@nixpkgs.nixlore.dev>
References: <372538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372538/commits/3b4123fdf2371bfeead91a33fe89f24e35ac76e9
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comment previously referenced `desktopToDarwinLauncher`, which was incorrect.
This change updates it to the correct function `desktopToDarwinBundle`.
---
 pkgs/build-support/make-darwin-bundle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/make-darwin-bundle/default.nix b/pkgs/build-support/make-darwin-bundle/default.nix
index 38999ea06460..c5fc4b5c87b9 100644
--- a/pkgs/build-support/make-darwin-bundle/default.nix
+++ b/pkgs/build-support/make-darwin-bundle/default.nix
@@ -1,7 +1,7 @@
 # given a package with an executable and an icon, make a darwin bundle for
 # it. This package should be used when generating launchers for native Darwin
 # applications. If the package conatins a .desktop file use
-# `desktopToDarwinLauncher` instead.
+# `desktopToDarwinBundle` instead.
 
 {
   lib,
