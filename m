From: "Soussi Mohamed Nour" <88513682+ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Update package.nix
Date: Sun, 17 Mar 2024 12:45:03 +0000
Message-ID: <296636.patch.c91a29a37861@nixpkgs.nixlore.dev>
In-Reply-To: <296636@nixpkgs.nixlore.dev>
References: <296636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296636/commits/c91a29a378611f11716072db62d4058606e45ae0
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jussi Kuokkanen <44469719+Lurkki14@users.noreply.github.com>
---
 pkgs/by-name/vi/vidmerger/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/vidmerger/package.nix b/pkgs/by-name/vi/vidmerger/package.nix
index 6680a78511de..2d6cb7262043 100644
--- a/pkgs/by-name/vi/vidmerger/package.nix
+++ b/pkgs/by-name/vi/vidmerger/package.nix
@@ -28,6 +28,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     ffmpeg
   ];
+  
   meta = with lib; {
     description = "Merge video & audio files via CLI ";
     homepage = "https://github.com/TGotwig/vidmerger";
