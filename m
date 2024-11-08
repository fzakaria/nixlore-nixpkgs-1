From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-wallpaperengine: 0-unstable-2024-10-13 -> 0-unstable-2024-11-8
Date: Fri, 08 Nov 2024 23:50:49 +0000
Message-ID: <354639.patch.c20abf409b2f@nixpkgs.nixlore.dev>
In-Reply-To: <354639@nixpkgs.nixlore.dev>
References: <354639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354639/commits/c20abf409b2fa4572398ed7a5920699be0c735e0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-wallpaperengine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/linux-wallpaperengine/package.nix b/pkgs/by-name/li/linux-wallpaperengine/package.nix
index 87fd5a7d73de..d4cf661455e8 100644
--- a/pkgs/by-name/li/linux-wallpaperengine/package.nix
+++ b/pkgs/by-name/li/linux-wallpaperengine/package.nix
@@ -160,13 +160,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "linux-wallpaperengine";
-  version = "0-unstable-2024-10-13";
+  version = "0-unstable-2024-11-8";
 
   src = fetchFromGitHub {
     owner = "Almamu";
     repo = "linux-wallpaperengine";
-    rev = "ec60a8a57153e49e3684c864a6d809fe9601336b";
-    hash = "sha256-M77Wp6tCXO2oFgfZ0+mdBT07CCYLsDDyHjeHtaDVvu8=";
+    rev = "4a063d0b84d331a0086b3f4605358ee177328d41";
+    hash = "sha256-IRTGFxHPRRRSg0J07pq8fpo1XbMT4aZC+wMVimZlH/Y=";
   };
 
   nativeBuildInputs = [
