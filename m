From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] _1oom: remove unused build inputs
Date: Tue, 03 Jun 2025 17:29:29 +0000
Message-ID: <413667.patch.8a40bf8fb1c4@nixpkgs.nixlore.dev>
In-Reply-To: <413667@nixpkgs.nixlore.dev>
References: <413667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413667/commits/8a40bf8fb1c48c7145afbff4e511134835de9c19
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/_1/_1oom/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/_1/_1oom/package.nix b/pkgs/by-name/_1/_1oom/package.nix
index ab4e1edc5580..7b685f8a037a 100644
--- a/pkgs/by-name/_1/_1oom/package.nix
+++ b/pkgs/by-name/_1/_1oom/package.nix
@@ -6,9 +6,7 @@
   autoreconfHook,
   allegro,
   libsamplerate,
-  libGLU,
   libX11,
-  libXext,
   SDL2,
   SDL2_mixer,
   readline,
@@ -35,9 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     allegro
     libsamplerate
-    libGLU
     libX11
-    libXext
     SDL2
     SDL2_mixer
     readline
