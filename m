From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pygame-ce: unpin SDL_classic_mixer again
Date: Wed, 14 May 2025 16:45:17 +0000
Message-ID: <407073.patch.7064a5a463e6@nixpkgs.nixlore.dev>
In-Reply-To: <407073@nixpkgs.nixlore.dev>
References: <407073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407073/commits/7064a5a463e6547f6bde2486af04ac4db749d7e1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygame-ce/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygame-ce/default.nix b/pkgs/development/python-modules/pygame-ce/default.nix
index eb1f645fa346..3df97d3af92d 100644
--- a/pkgs/development/python-modules/pygame-ce/default.nix
+++ b/pkgs/development/python-modules/pygame-ce/default.nix
@@ -20,7 +20,7 @@
   portmidi,
   SDL2_classic,
   SDL2_classic_image,
-  SDL2_classic_mixer_2_0,
+  SDL2_classic_mixer,
   SDL2_classic_ttf,
   numpy,
 
@@ -100,7 +100,7 @@ buildPythonPackage rec {
     portmidi
     SDL2_classic
     (SDL2_classic_image.override { enableSTB = false; })
-    SDL2_classic_mixer_2_0
+    SDL2_classic_mixer
     SDL2_classic_ttf
   ];
 
