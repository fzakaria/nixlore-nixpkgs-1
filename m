From: "Bintang" <bintangadiputrapratama@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keymapper: 4.0.2 -> 4.1.3
Date: Sun, 05 May 2024 16:39:00 +0000
Message-ID: <309311.patch.a9c5e3bffe72@nixpkgs.nixlore.dev>
In-Reply-To: <309311@nixpkgs.nixlore.dev>
References: <309311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309311/commits/a9c5e3bffe72035ac2876be6395853fde8b174b8
X-GitHub-Login: spitulax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/keymapper/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/keymapper/default.nix b/pkgs/tools/inputmethods/keymapper/default.nix
index 8886f5b691a6..167cf146e608 100644
--- a/pkgs/tools/inputmethods/keymapper/default.nix
+++ b/pkgs/tools/inputmethods/keymapper/default.nix
@@ -9,17 +9,19 @@
 , udev
 , wayland
 , libxkbcommon
+, gtk3
+, libappindicator
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keymapper";
-  version = "4.0.2";
+  version = "4.1.3";
 
   src = fetchFromGitHub {
     owner = "houmain";
     repo = "keymapper";
     rev = finalAttrs.version;
-    hash = "sha256-a9CuLchSSfS4w3pZylzdiUr/llMsuU2qDR3mJrAupZk=";
+    hash = "sha256-hzqZ8rr1qK++oUL+ZOiYLLmrN79SDcUYBFaepOUMu4s=";
   };
 
   # all the following must be in nativeBuildInputs
@@ -32,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     udev
     libusb1
     libxkbcommon
+    gtk3
+    libappindicator
   ];
 
   meta = {
