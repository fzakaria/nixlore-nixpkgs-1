From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] yt-dlp: add maintainer donteatoreo
Date: Fri, 03 Jan 2025 13:49:14 +0000
Message-ID: <370606.patch.6e7c15239fa5@nixpkgs.nixlore.dev>
In-Reply-To: <370606@nixpkgs.nixlore.dev>
References: <370606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370606/commits/6e7c15239fa5f90f584622c53212e2f6bdd019af
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 30d47ee506cdaa1dbb861d14a93e982c4e2231a2)
---
 pkgs/by-name/yt/yt-dlp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index 490a5eef9fd0..d9c0ca2ba1fb 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -100,6 +100,7 @@ python3Packages.buildPythonApplication rec {
     maintainers = with maintainers; [
       mkg20001
       SuperSandro2000
+      donteatoreo
     ];
     mainProgram = "yt-dlp";
   };
