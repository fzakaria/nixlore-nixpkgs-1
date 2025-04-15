From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] colobot: 0.2.1-alpha -> 0.2.2-alpha
Date: Tue, 15 Apr 2025 11:05:43 +0000
Message-ID: <398836.patch.351bf0e86cbd@nixpkgs.nixlore.dev>
In-Reply-To: <398836@nixpkgs.nixlore.dev>
References: <398836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398836/commits/351bf0e86cbdeb99eeab7803e0c1dd4a082bf269
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colobot/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/colobot/package.nix b/pkgs/by-name/co/colobot/package.nix
index a687dfb06b16..e720c73fe40d 100644
--- a/pkgs/by-name/co/colobot/package.nix
+++ b/pkgs/by-name/co/colobot/package.nix
@@ -28,13 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "colobot";
   # Maybe require an update to package colobot-data as well
   # in file data.nix next to this one
-  version = "0.2.1-alpha";
+  version = "0.2.2-alpha";
 
   src = fetchFromGitHub {
     owner = "colobot";
     repo = "colobot";
     tag = "colobot-gold-${finalAttrs.version}";
-    hash = "sha256-3iea2+5xCT0//NAjMHrynZKSoiOSgLTNMUQkRhXuXg8=";
+    hash = "sha256-QhNHtAG+hKq7qJhKWCJcP4ejm5YDOU8pyYtitJppVlU=";
   };
 
   nativeBuildInputs = [
@@ -58,8 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     openal
   ];
 
-  enableParallelBuilding = false;
-
   # The binary ends in games directory
   postInstall = ''
     mv $out/games $out/bin
