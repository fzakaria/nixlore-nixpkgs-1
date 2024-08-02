From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaldi: 0-unstable-2024-06-03 -> 0-unstable-2024-07-25
Date: Fri, 02 Aug 2024 12:05:06 +0000
Message-ID: <331755.patch.f4de0b978b60@nixpkgs.nixlore.dev>
In-Reply-To: <331755@nixpkgs.nixlore.dev>
References: <331755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331755/commits/f4de0b978b60903277ec8cfe1bb4502b9b1bf691
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/kaldi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/audio/kaldi/default.nix b/pkgs/tools/audio/kaldi/default.nix
index 0ad07bae9fd9..4b969c11ba78 100644
--- a/pkgs/tools/audio/kaldi/default.nix
+++ b/pkgs/tools/audio/kaldi/default.nix
@@ -19,13 +19,13 @@
 assert blas.implementation == "openblas" && lapack.implementation == "openblas";
 stdenv.mkDerivation (finalAttrs: {
   pname = "kaldi";
-  version = "0-unstable-2024-06-03";
+  version = "0-unstable-2024-07-25";
 
   src = fetchFromGitHub {
     owner = "kaldi-asr";
     repo = "kaldi";
-    rev = "67548a31c45f93d8b25ee553c5969d6a6d5d9408";
-    sha256 = "sha256-yCyBha7i2rxYjEDRYdg8QI7raCEkOPT0Tc8dzSamsmc=";
+    rev = "122a3f239ed2f24271eb61b9aa3060fa06b820ac";
+    sha256 = "sha256-tUb4YeYXFWpxV4GONoxo2QwRqbBemqm2sFP6jkoiBWA=";
   };
 
   cmakeFlags = [
