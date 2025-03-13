From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hblock: 3.5.0 -> 3.5.1
Date: Thu, 13 Mar 2025 07:52:03 +0000
Message-ID: <389447.patch.5809d44dc47b@nixpkgs.nixlore.dev>
In-Reply-To: <389447@nixpkgs.nixlore.dev>
References: <389447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389447/commits/5809d44dc47b84b3164756fa99ff348f02927fed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hb/hblock/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hb/hblock/package.nix b/pkgs/by-name/hb/hblock/package.nix
index 67294d37ff9d..44cb953f09c2 100644
--- a/pkgs/by-name/hb/hblock/package.nix
+++ b/pkgs/by-name/hb/hblock/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "hblock";
-  version = "3.5.0";
+  version = "3.5.1";
 
   src = fetchFromGitHub {
     owner = "hectorm";
     repo = "hblock";
     rev = "v${version}";
-    hash = "sha256-XnBmKOZBHWyjNlv+L24LYns05oGTOJnNNzM0jCwZMuI=";
+    hash = "sha256-cke3MppQm8p8B9+5IcvCplw6CtyRbgq46wHqli7U77I=";
   };
 
   buildInputs = [
