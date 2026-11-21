From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] repro-env: 0.4.5 -> 0.4.7
Date: Sat, 21 Nov 2026 06:23:56 +0000
Message-ID: <591184.patch.7320eb2b94ba@nixpkgs.nixlore.dev>
In-Reply-To: <591184@nixpkgs.nixlore.dev>
References: <591184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591184/commits/7320eb2b94ba948f29e291b7a65d6f354e6cdf38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/repro-env/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/repro-env/package.nix b/pkgs/by-name/re/repro-env/package.nix
index 3618870497fd..f0fab9dcdbc0 100644
--- a/pkgs/by-name/re/repro-env/package.nix
+++ b/pkgs/by-name/re/repro-env/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "repro-env";
-  version = "0.4.5";
+  version = "0.4.7";
 
   src = fetchFromGitHub {
     owner = "kpcyrd";
     repo = "repro-env";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-McmZ5KzWGJYx+f3rXTUQK9sVaAZW7RxA2w2o8f/3kvU=";
+    hash = "sha256-XJir6mUi1Dk+TIutcgl3Mh45160V/k9iJ5mJhQmEIQE=";
   };
 
-  cargoHash = "sha256-0gTClY+jWfUpNa1aC/I5waSeZirB/sPGVno0qWYHTsA=";
+  cargoHash = "sha256-ZVe9y+N43vP3Z1zYFObIIrMx9PEGmhFENWDLx7e+u/U=";
 
   nativeBuildInputs = [ pkg-config ];
 
