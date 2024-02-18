From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] gitbutler: Remove unused scheme handler
Date: Sun, 18 Feb 2024 05:35:23 +0000
Message-ID: <289664.patch.7c4226245cba@nixpkgs.nixlore.dev>
In-Reply-To: <289664@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664/commits/7c4226245cba576583788c5a184d7b80fdf60b6f
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitbutler/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index 792377075969..42182c311d00 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -75,7 +75,6 @@ rustPlatform.buildRustPackage rec {
       icon = "gitbutler";
       terminal = false;
       type = "Application";
-      mimeTypes = [ "x-scheme-handler/gitbutler" ];
     })
   ];
 
