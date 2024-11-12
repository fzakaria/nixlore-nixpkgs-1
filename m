From: "Kyle Sferrazza" <git@kylesferrazza.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipscan: no longer broken
Date: Tue, 12 Nov 2024 22:34:33 +0000
Message-ID: <355541.patch.1b3154e6667b@nixpkgs.nixlore.dev>
In-Reply-To: <355541@nixpkgs.nixlore.dev>
References: <355541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355541/commits/1b3154e6667b9f37f654764893b2f8614d01cbab
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes #355412
---
 pkgs/by-name/ip/ipscan/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ip/ipscan/package.nix b/pkgs/by-name/ip/ipscan/package.nix
index be0ecf0b1d04..f4b10cbd806b 100644
--- a/pkgs/by-name/ip/ipscan/package.nix
+++ b/pkgs/by-name/ip/ipscan/package.nix
@@ -53,7 +53,5 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Only;
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ kylesferrazza totoroot ];
-    # Very similar issue to hdfview, see: https://github.com/NixOS/nixpkgs/issues/340048
-    broken = true;
   };
 }
