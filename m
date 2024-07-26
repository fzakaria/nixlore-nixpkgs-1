From: "jh-devv" <jesper.halenius@jh-devv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] cosmic-player: format prefix
Date: Fri, 26 Jul 2024 12:54:09 +0000
Message-ID: <330167.patch.54db3a799b8e@nixpkgs.nixlore.dev>
In-Reply-To: <330167@nixpkgs.nixlore.dev>
References: <330167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330167/commits/54db3a799b8edfd0ae3f602fc5d1abd9469d2a13
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/co/cosmic-player/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
index 4b1ddb4d82d0..f4bcdb6d10c3 100644
--- a/pkgs/by-name/co/cosmic-player/package.nix
+++ b/pkgs/by-name/co/cosmic-player/package.nix
@@ -62,9 +62,7 @@ rustPlatform.buildRustPackage rec {
   dontUseJustBuild = true;
 
   justFlags = [
-    "--set"
-    "prefix"
-    (placeholder "out")
+    "--set prefix ${placeholder "out"}"
     "--set"
     "bin-src"
     "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-player"
