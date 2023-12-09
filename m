From: "notohh" <github@notohh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] spotify-player: bump to 0.16.2
Date: Sat, 09 Dec 2023 10:06:08 +0000
Message-ID: <273106.patch.a598bfa62b3b@nixpkgs.nixlore.dev>
In-Reply-To: <273106@nixpkgs.nixlore.dev>
References: <273106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273106/commits/a598bfa62b3b5aecddf9158f5560b35c64b871ac
X-GitHub-Login: notohh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spotify-player/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/spotify-player/default.nix b/pkgs/applications/audio/spotify-player/default.nix
index ff41b6da6bf8..235e77aac356 100644
--- a/pkgs/applications/audio/spotify-player/default.nix
+++ b/pkgs/applications/audio/spotify-player/default.nix
@@ -33,16 +33,16 @@ assert lib.assertOneOf "withAudioBackend" withAudioBackend [ "" "alsa" "pulseaud
 
 rustPlatform.buildRustPackage rec {
   pname = "spotify-player";
-  version = "0.16.1";
+  version = "0.16.2";
 
   src = fetchFromGitHub {
     owner = "aome510";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-wetodRX3bKU7DxDrBR5ordtIsO90u0W25UFV05gN7eQ=";
+    hash = "sha256-AP8hVrFiYNBOm8c8rcy3c4YjPhqMEQjx/2xZy6wOtVI=";
   };
 
-  cargoHash = "sha256-4J10XG+L/2CrHT2lzrwx/8jltFoLV7AXSFntRVNV/aQ=";
+  cargoHash = "sha256-89MV1CAGK8bWVNe1sNNv1wvjdVcgwaKR6eO6yOtOHNw=";
 
   nativeBuildInputs = [
     pkg-config
