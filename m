From: "Tibso" <thibaut.dls28@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulseeffects-legacy: 4.8.7 -> 4.8.7-unstable-2024-09-17
Date: Sun, 12 Jan 2025 17:24:41 +0000
Message-ID: <373241.patch.8ab6ca7705e2@nixpkgs.nixlore.dev>
In-Reply-To: <373241@nixpkgs.nixlore.dev>
References: <373241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373241/commits/8ab6ca7705e2d1b780870e8f147aa4933cf8f28c
X-GitHub-Login: Tibso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulseeffects-legacy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pu/pulseeffects-legacy/package.nix b/pkgs/by-name/pu/pulseeffects-legacy/package.nix
index 995b3be2a477..ed4ea7cd6bbf 100644
--- a/pkgs/by-name/pu/pulseeffects-legacy/package.nix
+++ b/pkgs/by-name/pu/pulseeffects-legacy/package.nix
@@ -46,15 +46,15 @@ let
     zam-plugins # maximizer
   ];
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pulseeffects";
-  version = "4.8.7";
+  version = "4.8.7-unstable-2024-09-17";
 
   src = fetchFromGitHub {
     owner = "wwmm";
     repo = "pulseeffects";
-    rev = "v${version}";
-    sha256 = "sha256-ldvcA8aTHOgaascH6MF4CzmJ8I2rYOiR0eAkCZzvK/M=";
+    rev = "fbe0a724c1405cee624802f381476cf003dfcfa";
+    hash = "sha256-tyVUWc8w08WUnJRTjJVTIiG/YBWTETNYG+4amwEYezY=";
   };
 
   nativeBuildInputs = [
