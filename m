From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fteqw: fix missing libGL
Date: Thu, 03 Apr 2025 07:01:59 +0000
Message-ID: <395680.patch.1a9fbf997c6a@nixpkgs.nixlore.dev>
In-Reply-To: <395680@nixpkgs.nixlore.dev>
References: <395680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395680/commits/1a9fbf997c6a50b1204ebe0529b88b07389da72f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/fteqw/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/fteqw/default.nix b/pkgs/games/fteqw/default.nix
index c99c4b28bee5..c6b959e61e65 100644
--- a/pkgs/games/fteqw/default.nix
+++ b/pkgs/games/fteqw/default.nix
@@ -36,6 +36,7 @@
         libmad
         SDL2
         SDL2_mixer
+        libGL
         libpng
         alsa-lib
         gnutls
