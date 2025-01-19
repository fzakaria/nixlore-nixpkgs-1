From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] webcord: add NotAShelf to maintainers
Date: Sun, 19 Jan 2025 23:47:51 +0000
Message-ID: <375192.patch.679bfc2e2f68@nixpkgs.nixlore.dev>
In-Reply-To: <375192@nixpkgs.nixlore.dev>
References: <375192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375192/commits/679bfc2e2f68860be11c4e3e3753d95595f8d582
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit daa15f05473fd2dc995bb1c2935c3021297e7a62)
---
 pkgs/by-name/we/webcord/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/we/webcord/package.nix b/pkgs/by-name/we/webcord/package.nix
index a97b1e91bee7..8372cbbad729 100644
--- a/pkgs/by-name/we/webcord/package.nix
+++ b/pkgs/by-name/we/webcord/package.nix
@@ -88,6 +88,7 @@ buildNpmPackage rec {
     mainProgram = "webcord";
     maintainers = with lib.maintainers; [
       huantian
+      NotAShelf
     ];
     platforms = lib.platforms.linux;
   };
