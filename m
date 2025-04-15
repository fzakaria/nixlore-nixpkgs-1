From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] colobot-data: 0.2.0-alpha -> 0.2.2-alpha
Date: Tue, 15 Apr 2025 11:05:41 +0000
Message-ID: <398836.patch.797bb84c85a1@nixpkgs.nixlore.dev>
In-Reply-To: <398836@nixpkgs.nixlore.dev>
References: <398836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398836/commits/797bb84c85a14ed6fd9113b4ab2ce4665c6f945c
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colobot/data.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/colobot/data.nix b/pkgs/by-name/co/colobot/data.nix
index cf538fcda729..5d0ccf49d219 100644
--- a/pkgs/by-name/co/colobot/data.nix
+++ b/pkgs/by-name/co/colobot/data.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "colobot-data";
-  version = "0.2.0-alpha";
+  version = "0.2.2-alpha";
 
   src = fetchFromGitHub {
     owner = "colobot";
     repo = "colobot-data";
     tag = "colobot-gold-${finalAttrs.version}";
-    hash = "sha256-yzIbAzrGsDe6hO0GHF9gjnj7IE8B7+5LDbvjZi4Wtms=";
+    hash = "sha256-Voxfc5iCFT7gyahaai5wLPi6fe7dWryYLjfNjfXpwWs=";
   };
 
   nativeBuildInputs = [
@@ -30,7 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [ gettext ];
 
-  enableParallelBuilding = false;
   # Build procedure requires the data folder
   patchPhase = ''
     cp -r $src localSrc
