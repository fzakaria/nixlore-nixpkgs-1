From: "Marcel" <47798787+Supermarcel10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] - Removed trailing whitespace
Date: Sun, 20 Apr 2025 09:18:54 +0000
Message-ID: <400299.patch.340aef7e625f@nixpkgs.nixlore.dev>
In-Reply-To: <400299@nixpkgs.nixlore.dev>
References: <400299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400299/commits/340aef7e625f883a34774590d30bf5e5afb2ebb3
X-GitHub-Login: Supermarcel10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwuzla/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bitwuzla/package.nix b/pkgs/by-name/bi/bitwuzla/package.nix
index 81e016fbb154..03e9ba98d0e7 100644
--- a/pkgs/by-name/bi/bitwuzla/package.nix
+++ b/pkgs/by-name/bi/bitwuzla/package.nix
@@ -22,7 +22,7 @@ let
   kissatPkgConfig = stdenv.mkDerivation {
     name = "kissat-pkgconfig";
     inherit (kissat) version;
-    
+
     dontUnpack = true;
     dontConfigure = true;
     dontBuild = true;
