From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] _1oom: drop SDL dependencies
Date: Tue, 03 Jun 2025 17:29:26 +0000
Message-ID: <413667.patch.957775802e3c@nixpkgs.nixlore.dev>
In-Reply-To: <413667@nixpkgs.nixlore.dev>
References: <413667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413667/commits/957775802e3c9aecd8d7312bc652e8209a4352d9
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are ignored in favor of the SDL2.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/_1/_1oom/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/_1/_1oom/package.nix b/pkgs/by-name/_1/_1oom/package.nix
index 9cbe274038e2..6e4aa7d59504 100644
--- a/pkgs/by-name/_1/_1oom/package.nix
+++ b/pkgs/by-name/_1/_1oom/package.nix
@@ -9,8 +9,6 @@
   libGLU,
   libX11,
   libXext,
-  SDL,
-  SDL_mixer,
   SDL2,
   SDL2_mixer,
   readline,
@@ -36,8 +34,6 @@ stdenv.mkDerivation rec {
     libGLU
     libX11
     libXext
-    SDL
-    SDL_mixer
     SDL2
     SDL2_mixer
     readline
