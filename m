From: "Hadrian Lau" <118540129+udontur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Update pkgs/by-name/os/ossdmk/package.nix
Date: Mon, 21 Apr 2025 09:22:11 +0000
Message-ID: <400495.patch.56176709bca8@nixpkgs.nixlore.dev>
In-Reply-To: <400495@nixpkgs.nixlore.dev>
References: <400495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400495/commits/56176709bca86e944ca5257a7c9fdd3f14fd1375
X-GitHub-Login: hhei48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
---
 pkgs/by-name/os/ossdmk/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/os/ossdmk/package.nix b/pkgs/by-name/os/ossdmk/package.nix
index 4bfcb62352fd..8fe1bad67181 100644
--- a/pkgs/by-name/os/ossdmk/package.nix
+++ b/pkgs/by-name/os/ossdmk/package.nix
@@ -18,7 +18,6 @@ stdenv.mkDerivation rec {
   installPhase = ''
   runHook preInstall
 
-    mkdir -p $out/bin
     install -Dm755 ./ossdmk $out/bin/ossdmk
   
   runHook postInstall
