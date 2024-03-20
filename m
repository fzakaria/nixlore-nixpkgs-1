From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] abc-verifier: unstable-2023-10-13 -> unstable-2024-03-04
Date: Wed, 20 Mar 2024 20:45:10 +0000
Message-ID: <297531.patch.00f9f17616ae@nixpkgs.nixlore.dev>
In-Reply-To: <297531@nixpkgs.nixlore.dev>
References: <297531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297531/commits/00f9f17616ae808ea5a9bfba4ebacdf2e6e987e1
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/abc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/abc/default.nix b/pkgs/applications/science/logic/abc/default.nix
index 1685bb7aba33..fcbea9fe2285 100644
--- a/pkgs/applications/science/logic/abc/default.nix
+++ b/pkgs/applications/science/logic/abc/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname   = "abc-verifier";
-  version = "unstable-2023-10-13";
+  version = "unstable-2024-03-04";
 
   src = fetchFromGitHub {
     owner = "yosyshq";
     repo  = "abc";
-    rev   = "896e5e7dedf9b9b1459fa019f1fa8aa8101fdf43";
-    hash  = "sha256-ou+E2lvDEOxXRXNygE/TyVi7quqk+CJHRI+HDI0xljE=";
+    rev   = "0cd90d0d2c5338277d832a1d890bed286486bcf5";
+    hash  = "sha256-1v/HOYF/ZdfR75eC3uYySKs2k6ZLCTUI0rtzPQs0hKQ=";
   };
 
   nativeBuildInputs = [ cmake ];
