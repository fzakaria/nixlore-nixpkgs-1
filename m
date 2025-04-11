From: =?utf-8?q?Nikodem_Rabuli=C5=84ski?= <nikodem@rabulinski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] libkrun: add nrabulinski to maintainers
Date: Fri, 11 Apr 2025 12:51:58 +0000
Message-ID: <397932.patch.3163b7e8d349@nixpkgs.nixlore.dev>
In-Reply-To: <397932@nixpkgs.nixlore.dev>
References: <397932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397932/commits/3163b7e8d349c637f6236a098c1a1113b1aa3d7e
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libkrun/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libkrun/package.nix b/pkgs/by-name/li/libkrun/package.nix
index 610c757bb7ac..97e7644ac7e1 100644
--- a/pkgs/by-name/li/libkrun/package.nix
+++ b/pkgs/by-name/li/libkrun/package.nix
@@ -85,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [
       nickcao
       RossComputerGuy
+      nrabulinski
     ];
     platforms = libkrunfw.meta.platforms;
   };
