From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaldi: 0-unstable-2024-10-04 -> 0-unstable-2024-11-29
Date: Tue, 10 Dec 2024 21:43:26 +0000
Message-ID: <364045.patch.0f4d1da02a97@nixpkgs.nixlore.dev>
In-Reply-To: <364045@nixpkgs.nixlore.dev>
References: <364045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364045/commits/0f4d1da02a97ef69862dc0dd61aa593b92fbffe7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/kaldi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/audio/kaldi/default.nix b/pkgs/tools/audio/kaldi/default.nix
index 9a2eb15fee14..98ffd5f41b71 100644
--- a/pkgs/tools/audio/kaldi/default.nix
+++ b/pkgs/tools/audio/kaldi/default.nix
@@ -19,13 +19,13 @@
 assert blas.implementation == "openblas" && lapack.implementation == "openblas";
 stdenv.mkDerivation (finalAttrs: {
   pname = "kaldi";
-  version = "0-unstable-2024-10-04";
+  version = "0-unstable-2024-11-29";
 
   src = fetchFromGitHub {
     owner = "kaldi-asr";
     repo = "kaldi";
-    rev = "4a8b7f673275597fef8a15b160124bd0985b59bd";
-    sha256 = "sha256-CY40zkVP0ZTjOBjnmVyFdqaHdAxuGGH82GzudoA5MyM=";
+    rev = "701f13107fda71195ab76a7f9f51ed45ce4ec728";
+    sha256 = "sha256-Uusj5nkLyOiPI0mAdlykBDNEzHWE+tU/kUhVYzwjhOY=";
   };
 
   cmakeFlags = [
