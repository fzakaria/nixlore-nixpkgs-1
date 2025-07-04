From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libuvc: unstable-2020-11-29 -> 0.0.7-unstable-2024-03-05
Date: Fri, 04 Jul 2025 06:28:01 +0000
Message-ID: <422310.patch.9d20e72bc4f9@nixpkgs.nixlore.dev>
In-Reply-To: <422310@nixpkgs.nixlore.dev>
References: <422310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422310/commits/9d20e72bc4f9333cab3b7da25664c1af907d419c
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libuvc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libuvc/package.nix b/pkgs/by-name/li/libuvc/package.nix
index 2d8a99191471..0d34f2e3476e 100644
--- a/pkgs/by-name/li/libuvc/package.nix
+++ b/pkgs/by-name/li/libuvc/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "libuvc";
-  version = "unstable-2020-11-29";
+  version = "0.0.7-unstable-2024-03-05";
 
   src = fetchFromGitHub {
     owner = "libuvc";
     repo = "libuvc";
-    rev = "5cddef71b17d41f7e98875a840c50d9704c3d2b2";
-    sha256 = "0kranb0x1k5qad8rwxnn1w9963sbfj2cfzdgpfmlivb04544m2j7";
+    rev = "047920bcdfb1dac42424c90de5cc77dfc9fba04d";
+    hash = "sha256-Ds4N9ezdO44eBszushQVvK0SUVDwxGkUty386VGqbT0=";
   };
 
   nativeBuildInputs = [
