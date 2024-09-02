From: "Vedant" <83997633+vedantmgoyal9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aliae: remove static_build
Date: Mon, 02 Sep 2024 22:21:33 +0000
Message-ID: <339118.patch.4ed45e0921f8@nixpkgs.nixlore.dev>
In-Reply-To: <339118@nixpkgs.nixlore.dev>
References: <339118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339118/commits/4ed45e0921f8abefaacae58cbb6f9bb0667320be
X-GitHub-Login: vedantmgoyal9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/aliae/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/al/aliae/package.nix b/pkgs/by-name/al/aliae/package.nix
index 49e4c665ad52..7d8b7c73436e 100644
--- a/pkgs/by-name/al/aliae/package.nix
+++ b/pkgs/by-name/al/aliae/package.nix
@@ -32,7 +32,6 @@ buildGoModule rec {
   tags = [
     "netgo"
     "osusergo"
-    "static_build"
   ];
 
   postInstall =
