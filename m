From: "notohh" <github@notohh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] spotify-player: 0.15.2 -> 0.16.1
Date: Sat, 09 Dec 2023 10:06:06 +0000
Message-ID: <273106.patch.dbc60b414172@nixpkgs.nixlore.dev>
In-Reply-To: <273106@nixpkgs.nixlore.dev>
References: <273106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273106/commits/dbc60b414172904b88478926e85abbac6aa6d439
X-GitHub-Login: notohh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spotify-player/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/spotify-player/default.nix b/pkgs/applications/audio/spotify-player/default.nix
index aa13693541e1..78b04c0d433d 100644
--- a/pkgs/applications/audio/spotify-player/default.nix
+++ b/pkgs/applications/audio/spotify-player/default.nix
@@ -33,16 +33,16 @@ assert lib.assertOneOf "withAudioBackend" withAudioBackend [ "" "alsa" "pulseaud
 
 rustPlatform.buildRustPackage rec {
   pname = "spotify-player";
-  version = "0.15.2";
+  version = "0.16.1";
 
   src = fetchFromGitHub {
     owner = "aome510";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-yYn8xuJE0mILF7poiTbHCmFswP/xG+BbL+AASrLpbAs=";
+    hash = "sha256-wetodRX3bKU7DxDrBR5ordtIsO90u0W25UFV05gN7eQ=";
   };
 
-  cargoHash = "sha256-/q7xrsuRym5oDCGJRpBTdBach2CAbhCCC3cPFzCT4PU=";
+  cargoHash = "sha256-4J10XG+L/2CrHT2lzrwx/8jltFoLV7AXSFntRVNV/aQ=";
 
   nativeBuildInputs = [
     pkg-config
@@ -99,4 +99,4 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dit7ya xyven1 ];
   };
-}
+}
\ No newline at end of file
