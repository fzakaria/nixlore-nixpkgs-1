From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] suscan: unstable-2022-07-05 -> 0.3.0
Date: Sat, 27 Jul 2024 18:07:15 +0000
Message-ID: <330477.patch.a77ec8862d37@nixpkgs.nixlore.dev>
In-Reply-To: <330477@nixpkgs.nixlore.dev>
References: <330477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330477/commits/a77ec8862d37ca70d9cb3b1ecc8d4e64a89271e9
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing really changed, only upstream tagged the same commit as v0.3.0,
see:
https://github.com/BatchDrake/suscan/compare/37dad542b97aff24654f0bb80fb8e85af7cb84ab...v0.3.0
---
 pkgs/applications/radio/suscan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/suscan/default.nix b/pkgs/applications/radio/suscan/default.nix
index d2b13784a72c..b798c33310ac 100644
--- a/pkgs/applications/radio/suscan/default.nix
+++ b/pkgs/applications/radio/suscan/default.nix
@@ -13,12 +13,12 @@
 
 stdenv.mkDerivation rec {
   pname = "suscan";
-  version = "unstable-2022-07-05";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "BatchDrake";
     repo = "suscan";
-    rev = "37dad542b97aff24654f0bb80fb8e85af7cb84ab";
+    rev = "v${version}";
     sha256 = "sha256-h1ogtYjkqiHb1/NAJfJ0HQIvGnZM2K/PSP5nqLXUf9M=";
   };
 
