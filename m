From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lavalink: 4.0.8 -> 4.1.0
Date: Thu, 05 Jun 2025 03:41:44 +0000
Message-ID: <414127.patch.654329e538d1@nixpkgs.nixlore.dev>
In-Reply-To: <414127@nixpkgs.nixlore.dev>
References: <414127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414127/commits/654329e538d1450ad635ff22c9beeaa0f1f5952f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lavalink/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lavalink/package.nix b/pkgs/by-name/la/lavalink/package.nix
index 1ca9d11765e2..1f2bf7c389e8 100644
--- a/pkgs/by-name/la/lavalink/package.nix
+++ b/pkgs/by-name/la/lavalink/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lavalink";
-  version = "4.0.8";
+  version = "4.1.0";
 
   src = fetchurl {
     url = "https://github.com/lavalink-devs/Lavalink/releases/download/${finalAttrs.version}/Lavalink.jar";
-    hash = "sha256-G4a9ltPq/L0vcazTQjStTlOOtwrBi37bYUNQHy5CV9Y=";
+    hash = "sha256-1rtcBmJXFfPcQdhYpDswsYdDHP5k4vvxJldKQ7rmHnQ=";
   };
 
   nativeBuildInputs = [
