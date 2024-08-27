From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melonDS: 0.9.5-unstable-2024-08-19 -> 0.9.5-unstable-2024-08-21
Date: Tue, 27 Aug 2024 11:33:31 +0000
Message-ID: <337687.patch.658984c6e52b@nixpkgs.nixlore.dev>
In-Reply-To: <337687@nixpkgs.nixlore.dev>
References: <337687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337687/commits/658984c6e52b6969107a76a56cc77211bc55d175
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melonDS/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/melonDS/package.nix b/pkgs/by-name/me/melonDS/package.nix
index 9c4130f06015..6ab2a211b710 100644
--- a/pkgs/by-name/me/melonDS/package.nix
+++ b/pkgs/by-name/me/melonDS/package.nix
@@ -27,13 +27,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "melonDS";
-  version = "0.9.5-unstable-2024-08-19";
+  version = "0.9.5-unstable-2024-08-21";
 
   src = fetchFromGitHub {
     owner = "melonDS-emu";
     repo = "melonDS";
-    rev = "824eb370e4bbf8f4b90279b0488b65bff2bda683";
-    hash = "sha256-caVkdth4/7+WyjNcayZ1ww5kvvMmEycZP5nEZ9p3rO4=";
+    rev = "4f6498c99c5dcdb780371fe936d49e32df148e6e";
+    hash = "sha256-GfcPWWWAO9zQrqr2+CxNMaIxcfswZhDw1DFjrmpWZ2Q=";
   };
 
   nativeBuildInputs = [
