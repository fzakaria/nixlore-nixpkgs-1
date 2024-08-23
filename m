From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] cro-mag-rally: remove CMAKE_BUILD_TYPE from cmakeFlags
Date: Fri, 23 Aug 2024 20:04:39 +0000
Message-ID: <336854.patch.1a2360f0b4bc@nixpkgs.nixlore.dev>
In-Reply-To: <336854@nixpkgs.nixlore.dev>
References: <336854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336854/commits/1a2360f0b4bce5e8aed9a03deda413f0208b3ba8
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cro-mag-rally/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/cr/cro-mag-rally/package.nix b/pkgs/by-name/cr/cro-mag-rally/package.nix
index 781ddad7fd05..93ca67f0a86a 100644
--- a/pkgs/by-name/cr/cro-mag-rally/package.nix
+++ b/pkgs/by-name/cr/cro-mag-rally/package.nix
@@ -26,8 +26,6 @@ stdenv.mkDerivation {
     SDL2
   ];
 
-  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
-
   installPhase = ''
     runHook preInstall
     mkdir -p "$out/share/CroMagRally"
