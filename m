From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] libepoxy: add jwillikers as maintainer
Date: Thu, 14 Nov 2024 21:25:52 +0000
Message-ID: <356004.patch.f55c050bf0aa@nixpkgs.nixlore.dev>
In-Reply-To: <356004@nixpkgs.nixlore.dev>
References: <356004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356004/commits/f55c050bf0aa5826894e2b9d3e04d4a5289fc90a
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libepoxy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libepoxy/default.nix b/pkgs/development/libraries/libepoxy/default.nix
index 624cb25f5d3c..d83a8daf6a78 100644
--- a/pkgs/development/libraries/libepoxy/default.nix
+++ b/pkgs/development/libraries/libepoxy/default.nix
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library for handling OpenGL function pointer management";
     homepage = "https://github.com/anholt/libepoxy";
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ jwillikers ];
     platforms = platforms.unix;
     pkgConfigModules = [ "epoxy" ];
   };
