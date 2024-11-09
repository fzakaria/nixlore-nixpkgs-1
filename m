From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/34] archivebox: Format
Date: Sat, 09 Nov 2024 20:02:08 +0000
Message-ID: <354836.patch.a7b8c050b92f@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/a7b8c050b92fcf2e23807455b11fd410eaa4d98e
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archivebox/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ar/archivebox/package.nix b/pkgs/by-name/ar/archivebox/package.nix
index bb222095da26..13513a95e027 100644
--- a/pkgs/by-name/ar/archivebox/package.nix
+++ b/pkgs/by-name/ar/archivebox/package.nix
@@ -84,7 +84,6 @@ python.pkgs.buildPythonApplication rec {
     w3lib
     yt-dlp
   ];
-
   makeWrapperArgs =
     [
       "--set USE_NODE True" # used through dependencies, not needed explicitly
