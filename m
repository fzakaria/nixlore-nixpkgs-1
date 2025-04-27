From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5: remove unused pcre dependecy
Date: Sun, 27 Apr 2025 15:05:58 +0000
Message-ID: <402308.patch.04d7426caa8b@nixpkgs.nixlore.dev>
In-Reply-To: <402308@nixpkgs.nixlore.dev>
References: <402308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402308/commits/04d7426caa8bb93322130312f20572ee7a1847d7
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repo doesn't contain any reference to pcre at all. Building without pcre works fine and there's also no reference to pcre in the build output either.
---
 pkgs/tools/inputmethods/fcitx5/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/default.nix b/pkgs/tools/inputmethods/fcitx5/default.nix
index 325c1a7e6b3b..c511084b7c5b 100644
--- a/pkgs/tools/inputmethods/fcitx5/default.nix
+++ b/pkgs/tools/inputmethods/fcitx5/default.nix
@@ -29,7 +29,6 @@
   libthai,
   libdatrie,
   xcbutilkeysyms,
-  pcre,
   xcbutil,
   xcbutilwm,
   xcb-imdkit,
@@ -89,7 +88,6 @@ stdenv.mkDerivation rec {
     libsepol
     libXdmcp
     libxkbcommon
-    pcre
     xcbutil
     xcbutilwm
     xcbutilkeysyms
