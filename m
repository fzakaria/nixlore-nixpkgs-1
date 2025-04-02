From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/28] stuntrally: add missing libX11
Date: Wed, 02 Apr 2025 14:20:34 +0000
Message-ID: <395499.patch.a4c7517b929a@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499/commits/a4c7517b929a6553c94ce18cfd766dc1b5193ee0
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/stuntrally/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/stuntrally/default.nix b/pkgs/games/stuntrally/default.nix
index c847ad4ceda4..6f0590dd0e1a 100644
--- a/pkgs/games/stuntrally/default.nix
+++ b/pkgs/games/stuntrally/default.nix
@@ -8,6 +8,7 @@
   mygui,
   ois,
   SDL2,
+  libX11,
   libvorbis,
   pkg-config,
   makeWrapper,
@@ -72,6 +73,7 @@ stdenv.mkDerivation rec {
     stuntrally_mygui
     ois
     SDL2
+    libX11
     libvorbis
     enet
     libXcursor
