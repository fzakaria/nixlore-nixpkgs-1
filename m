From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] gtkdialog: add aleksana to maintainers
Date: Fri, 27 Jun 2025 14:33:15 +0000
Message-ID: <420547.patch.9ce284819836@nixpkgs.nixlore.dev>
In-Reply-To: <420547@nixpkgs.nixlore.dev>
References: <420547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420547/commits/9ce284819836f7d715cf69ac4962d5dcf6e20be7
X-GitHub-Login: ahbrosha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3e470a0f6738274e6c2354fa56f9e1869475e5f7)
---
 pkgs/by-name/gt/gtkdialog/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gt/gtkdialog/package.nix b/pkgs/by-name/gt/gtkdialog/package.nix
index 95be71d2f6e0..8a9ae323a2e7 100644
--- a/pkgs/by-name/gt/gtkdialog/package.nix
+++ b/pkgs/by-name/gt/gtkdialog/package.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/puppylinux-woof-CE/gtkdialog";
     description = "Small utility for fast and easy GUI building from many scripted and compiled languages";
     mainProgram = "gtkdialog";
+    maintainers = with lib.maintainers; [ aleksana ];
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
   };
