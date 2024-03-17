From: "Soussi Mohamed Nour" <88513682+ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Update package.nix
Date: Sun, 17 Mar 2024 12:45:01 +0000
Message-ID: <296636.patch.3e54e8dcae03@nixpkgs.nixlore.dev>
In-Reply-To: <296636@nixpkgs.nixlore.dev>
References: <296636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296636/commits/3e54e8dcae03b12fc7dbd47a81f3e74f759b6d1d
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jussi Kuokkanen <44469719+Lurkki14@users.noreply.github.com>
---
 pkgs/by-name/vi/vidmerger/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/vi/vidmerger/package.nix b/pkgs/by-name/vi/vidmerger/package.nix
index 0e37a0ae0a4c..e04eaed07e29 100644
--- a/pkgs/by-name/vi/vidmerger/package.nix
+++ b/pkgs/by-name/vi/vidmerger/package.nix
@@ -26,7 +26,6 @@ rustPlatform.buildRustPackage rec {
   doCheck = false;
 
   buildInputs = [
-    # Example Run-time Additional Dependencies
     ffmpeg
   ];
   meta = with lib; {
