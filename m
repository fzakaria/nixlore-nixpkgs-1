From: "dagadtwok" <41807270+dagadtwok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pyorveil: Removed whitespace
Date: Thu, 13 Mar 2025 20:55:10 +0000
Message-ID: <389645.patch.ba29470bcecf@nixpkgs.nixlore.dev>
In-Reply-To: <389645@nixpkgs.nixlore.dev>
References: <389645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389645/commits/ba29470bcecf697a65a55b1b8a814ad54744e92a
X-GitHub-Login: dagadtwok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/pyroveil/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/games/pyroveil/default.nix b/pkgs/tools/games/pyroveil/default.nix
index 6fb4b1001d71..ffa1b8ad9322 100644
--- a/pkgs/tools/games/pyroveil/default.nix
+++ b/pkgs/tools/games/pyroveil/default.nix
@@ -34,7 +34,6 @@ stdenv.mkDerivation {
     git
     python311
   ];
-  
   cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
 
   postPatch = ''
