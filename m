From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] Bump
Date: Thu, 14 Dec 2023 22:12:09 +0000
Message-ID: <274313.patch.4c365208ca23@nixpkgs.nixlore.dev>
In-Reply-To: <274313@nixpkgs.nixlore.dev>
References: <274313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274313/commits/4c365208ca2353c26f7bcbe207ee9ef0ed6a3a2b
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simulide/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
index a6096561cfe7..bdcd18aedd14 100644
--- a/pkgs/by-name/si/simulide/package.nix
+++ b/pkgs/by-name/si/simulide/package.nix
@@ -62,7 +62,6 @@ stdenv.mkDerivation {
 
     $CC --version
     $CXX --version
-    g++ --version
     $LINK --version
     $CPP --version
     $LD --version
