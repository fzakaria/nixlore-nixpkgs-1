From: "Matteo Pacini" <matteo@codecraft.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] augustus: add matteopacini as darwin maintainer
Date: Thu, 18 Jul 2024 23:25:48 +0000
Message-ID: <328285.patch.24600e3c3835@nixpkgs.nixlore.dev>
In-Reply-To: <328285@nixpkgs.nixlore.dev>
References: <328285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328285/commits/24600e3c3835ce3618ec94494c0658373f41abb4
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/augustus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/augustus/default.nix b/pkgs/games/augustus/default.nix
index d86e822a04cb..bf141b819361 100644
--- a/pkgs/games/augustus/default.nix
+++ b/pkgs/games/augustus/default.nix
@@ -38,6 +38,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Keriew/augustus";
     license = licenses.agpl3Only;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ Thra11 ];
+    maintainers = with maintainers; [ Thra11 matteopacini ];
   };
 }
