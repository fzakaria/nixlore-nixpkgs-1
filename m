From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.pygame-ce: fix eval with nixpkgs
Date: Wed, 14 May 2025 16:43:50 +0000
Message-ID: <407071.patch.1dac2488fad8@nixpkgs.nixlore.dev>
In-Reply-To: <407071@nixpkgs.nixlore.dev>
References: <407071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407071/commits/1dac2488fad8cd23828e6884d938891812b1a02e
X-GitHub-Login: Mic92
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
 
