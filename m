From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaldi: 0-unstable-2024-07-25 -> 0-unstable-2024-09-16
Date: Wed, 18 Sep 2024 07:57:31 +0000
Message-ID: <342747.patch.dda4598ca1fc@nixpkgs.nixlore.dev>
In-Reply-To: <342747@nixpkgs.nixlore.dev>
References: <342747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342747/commits/dda4598ca1fc39081e9331ef76ae3dd7a4a3320f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/kaldi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/audio/kaldi/default.nix b/pkgs/tools/audio/kaldi/default.nix
index 4b969c11ba78..5b7242364834 100644
--- a/pkgs/tools/audio/kaldi/default.nix
+++ b/pkgs/tools/audio/kaldi/default.nix
@@ -19,13 +19,13 @@
 assert blas.implementation == "openblas" && lapack.implementation == "openblas";
 stdenv.mkDerivation (finalAttrs: {
   pname = "kaldi";
-  version = "0-unstable-2024-07-25";
+  version = "0-unstable-2024-09-16";
 
   src = fetchFromGitHub {
     owner = "kaldi-asr";
     repo = "kaldi";
-    rev = "122a3f239ed2f24271eb61b9aa3060fa06b820ac";
-    sha256 = "sha256-tUb4YeYXFWpxV4GONoxo2QwRqbBemqm2sFP6jkoiBWA=";
+    rev = "d9ab0465aa2849ff645c027110c48899d5ec6ca8";
+    sha256 = "sha256-usrHtVGkp++mU9rWI3u3vXJ8aAycujw9+5VQd0X0idY=";
   };
 
   cmakeFlags = [
