From: "A1029384756" <hayden.gray104@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odin: 0-unstable-2024-08-05 -> unstable-2024-10-12
Date: Sat, 12 Oct 2024 19:47:54 +0000
Message-ID: <348138.patch.8d52fbf7002f@nixpkgs.nixlore.dev>
In-Reply-To: <348138@nixpkgs.nixlore.dev>
References: <348138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348138/commits/8d52fbf7002f643adff8bdf43442440b9b5aef02
X-GitHub-Login: A1029384756
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin/package.nix | 6 +++---
 pkgs/by-name/ol/ols/package.nix  | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index 4a14bfa443aa..2e54d5e9c450 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -15,13 +15,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "odin";
-  version = "0-unstable-2024-08-05";
+  version = "0-unstable-2024-10-12";
 
   src = fetchFromGitHub {
     owner = "odin-lang";
     repo = "Odin";
-    rev = "a1c3c38f0453dcf94ba13d572fa392cb5331a878";
-    hash = "sha256-LYUy/llW3BFnRx6sdTF/8QdvK/v+5/ShKJR+ZXocC+4=";
+    rev = "af9ae4897ad9e526d74489ddd12cfae179639ff3";
+    hash = "sha256-ky3jiVk2KfOW4JjXqiCTdnbEu7bnmTVupw2r5fwyB00=";
   };
 
   postPatch =
diff --git a/pkgs/by-name/ol/ols/package.nix b/pkgs/by-name/ol/ols/package.nix
index ba4256065072..d6f7e9664dc2 100644
--- a/pkgs/by-name/ol/ols/package.nix
+++ b/pkgs/by-name/ol/ols/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "ols";
-  version = "0-unstable-2024-08-05";
+  version = "0-unstable-2024-10-12";
 
   src = fetchFromGitHub {
     owner = "DanielGavin";
     repo = "ols";
-    rev = "5f53ba1670b4bd44f6faf589823aa404f3c1a62b";
-    hash = "sha256-4Rw3eNXkmdRMLz9k1UaK6xr0KS4g4AnFpOcrWLos2jg=";
+    rev = "834ec9ad3f50add0ee8e44071275c318a9f35abb";
+    hash = "sha256-K32coqh6eCId+Rdfbu9TnN2RHDlvxF+BDsxAoP3Xk30=";
   };
 
   postPatch = ''
